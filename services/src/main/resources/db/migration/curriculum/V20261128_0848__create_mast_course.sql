CREATE SCHEMA IF NOT EXISTS curriculum;

CREATE TABLE curriculum.mast_course (
    id            BIGINT        GENERATED ALWAYS AS IDENTITY,
    code          VARCHAR(20)   NOT NULL,
    name          VARCHAR(50)   NOT NULL,
    credit_hour   INTEGER       NOT NULL,
    description   TEXT,
    created_at    TIMESTAMPTZ   NOT NULL DEFAULT now(),
    created_by    VARCHAR(20)   NOT NULL,
    modified_at   TIMESTAMPTZ,
    modified_by   VARCHAR(20),
    CONSTRAINT pk_mast_course      PRIMARY KEY (id),
    CONSTRAINT uq_mast_course_code UNIQUE (code),
    CONSTRAINT uq_mast_course_name UNIQUE (name)
);