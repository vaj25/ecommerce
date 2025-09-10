--
-- PostgreSQL database dump
--

-- Dumped from database version 14.15 (Ubuntu 14.15-1.pgdg22.04+1)
-- Dumped by pg_dump version 16.9

-- Started on 2025-09-10 09:49:12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 4 (class 2615 OID 2200)
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 214 (class 1259 OID 57444)
-- Name: dim_customer; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_customer (
    customer_sk bigint NOT NULL,
    customer_id character varying(32),
    customer_unique_id character varying(32),
    location_sk bigint,
    version integer,
    date_from timestamp without time zone,
    date_to timestamp without time zone
);


--
-- TOC entry 213 (class 1259 OID 57443)
-- Name: dim_customer_customer_sk_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dim_customer_customer_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 3346 (class 0 OID 0)
-- Dependencies: 213
-- Name: dim_customer_customer_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dim_customer_customer_sk_seq OWNED BY public.dim_customer.customer_sk;


--
-- TOC entry 212 (class 1259 OID 57436)
-- Name: dim_location; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_location (
    location_sk bigint NOT NULL,
    city character varying(32),
    state character varying(2),
    zip_code_prefix integer
);


--
-- TOC entry 211 (class 1259 OID 57435)
-- Name: dim_location_location_sk_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dim_location_location_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 3347 (class 0 OID 0)
-- Dependencies: 211
-- Name: dim_location_location_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dim_location_location_sk_seq OWNED BY public.dim_location.location_sk;


--
-- TOC entry 216 (class 1259 OID 57456)
-- Name: dim_order_status; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_order_status (
    order_status_sk bigint NOT NULL,
    order_status character varying(11),
    version integer,
    date_from timestamp without time zone,
    date_to timestamp without time zone
);


--
-- TOC entry 215 (class 1259 OID 57455)
-- Name: dim_order_status_order_status_sk_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dim_order_status_order_status_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 3348 (class 0 OID 0)
-- Dependencies: 215
-- Name: dim_order_status_order_status_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dim_order_status_order_status_sk_seq OWNED BY public.dim_order_status.order_status_sk;


--
-- TOC entry 210 (class 1259 OID 57383)
-- Name: dim_payment_method; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dim_payment_method (
    payment_method_sk bigint NOT NULL,
    payment_type character varying(11),
    version integer,
    date_from timestamp without time zone,
    date_to timestamp without time zone
);


--
-- TOC entry 209 (class 1259 OID 57382)
-- Name: dim_payment_method_payment_method_sk_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.dim_payment_method_payment_method_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 3349 (class 0 OID 0)
-- Dependencies: 209
-- Name: dim_payment_method_payment_method_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.dim_payment_method_payment_method_sk_seq OWNED BY public.dim_payment_method.payment_method_sk;


--
-- TOC entry 218 (class 1259 OID 57473)
-- Name: fact_payment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.fact_payment (
    payment_sk bigint NOT NULL,
    order_id character varying(32),
    payment_sequential integer,
    payment_installments integer,
    payment_value numeric(8,2),
    order_purchase_timestamp timestamp without time zone,
    order_approved_at timestamp without time zone,
    order_delivered_carrier_date timestamp without time zone,
    order_delivered_customer_date timestamp without time zone,
    order_estimated_delivery_date timestamp without time zone,
    order_status_sk bigint,
    customer_sk bigint,
    payment_method_sk bigint
);


--
-- TOC entry 217 (class 1259 OID 57472)
-- Name: fact_payment_payment_sk_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.fact_payment_payment_sk_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 3350 (class 0 OID 0)
-- Dependencies: 217
-- Name: fact_payment_payment_sk_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.fact_payment_payment_sk_seq OWNED BY public.fact_payment.payment_sk;


--
-- TOC entry 3191 (class 2604 OID 57447)
-- Name: dim_customer customer_sk; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_customer ALTER COLUMN customer_sk SET DEFAULT nextval('public.dim_customer_customer_sk_seq'::regclass);


--
-- TOC entry 3190 (class 2604 OID 57439)
-- Name: dim_location location_sk; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_location ALTER COLUMN location_sk SET DEFAULT nextval('public.dim_location_location_sk_seq'::regclass);


--
-- TOC entry 3192 (class 2604 OID 57459)
-- Name: dim_order_status order_status_sk; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_order_status ALTER COLUMN order_status_sk SET DEFAULT nextval('public.dim_order_status_order_status_sk_seq'::regclass);


--
-- TOC entry 3189 (class 2604 OID 57386)
-- Name: dim_payment_method payment_method_sk; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_payment_method ALTER COLUMN payment_method_sk SET DEFAULT nextval('public.dim_payment_method_payment_method_sk_seq'::regclass);


--
-- TOC entry 3193 (class 2604 OID 57476)
-- Name: fact_payment payment_sk; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.fact_payment ALTER COLUMN payment_sk SET DEFAULT nextval('public.fact_payment_payment_sk_seq'::regclass);


--
-- TOC entry 3197 (class 2606 OID 57441)
-- Name: dim_location dim_location_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dim_location
    ADD CONSTRAINT dim_location_pkey PRIMARY KEY (location_sk);


--
-- TOC entry 3198 (class 1259 OID 57448)
-- Name: idx_dim_customer_lookup; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dim_customer_lookup ON public.dim_customer USING btree (customer_id);


--
-- TOC entry 3199 (class 1259 OID 57449)
-- Name: idx_dim_customer_tk; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dim_customer_tk ON public.dim_customer USING btree (customer_sk);


--
-- TOC entry 3200 (class 1259 OID 57460)
-- Name: idx_dim_order_status_lookup; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dim_order_status_lookup ON public.dim_order_status USING btree (order_status);


--
-- TOC entry 3201 (class 1259 OID 57461)
-- Name: idx_dim_order_status_tk; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dim_order_status_tk ON public.dim_order_status USING btree (order_status_sk);


--
-- TOC entry 3194 (class 1259 OID 57387)
-- Name: idx_dim_payment_method_lookup; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dim_payment_method_lookup ON public.dim_payment_method USING btree (payment_type);


--
-- TOC entry 3195 (class 1259 OID 57388)
-- Name: idx_dim_payment_method_tk; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dim_payment_method_tk ON public.dim_payment_method USING btree (payment_method_sk);


-- Completed on 2025-09-10 09:49:14

--
-- PostgreSQL database dump complete
--

INSERT INTO public.dim_location
(location_sk)
VALUES(0);