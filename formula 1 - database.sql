CREATE DATABASE db_formula1;

USE db_formula1;

CREATE TABLE pais(
    cod_pais INT PRIMARY KEY,
    nome_pais VARCHAR(50) NOT NULL
);

CREATE TABLE piloto(
    cod_piloto INT PRIMARY KEY,
    nome_piloto VARCHAR(100) NOT NULL,
    cod_pais INT,
    salario DECIMAL(10,2),
    FOREIGN KEY (cod_pais)
    REFERENCES pais(cod_pais)
);

CREATE TABLE gp(
    cod_gp INT PRIMARY KEY,
    nome_gp VARCHAR(100) NOT NULL,
    qtd_voltas INT NOT NULL
);

INSERT INTO pais VALUES
(1,'Brasil'),
(2,'Italia'),
(3,'Franca'),
(4,'Portugal'),
(5,'Belgica'),
(6,'Nepal');

INSERT INTO piloto VALUES
(101,'Ayrton Senna',1,120000),
(102,'Felipe Massa',1,95000),
(103,'Rubens Barrichello',1,80000),
(104,'Nelson Piquet',1,110000),
(105,'Emerson Fittipaldi',1,70000),
(106,'Giuseppe Farina',2,75000),
(107,'Riccardo Patrese',2,85000),
(108,'Jarno Trulli',2,90000),
(109,'Alain Prost',3,100000),
(110,'Pierre Gasly',3,65000);

INSERT INTO gp VALUES
(1,'GP Brasil',71),
(2,'GP Italia',53),
(3,'GP Franca',70),
(4,'GP Monaco',78),
(5,'GP Silverstone',52);

SELECT nome_pais
FROM pais
WHERE nome_pais LIKE 'B%L';

SELECT nome_piloto
FROM piloto
WHERE cod_pais IN (1,2,3);

SELECT nome_piloto
FROM piloto;

SELECT
nome_gp AS 'GRANDE PREMIO',
qtd_voltas AS 'QUANTIDADE DE VOLTAS'
FROM gp;

SELECT
piloto.nome_piloto AS 'PILOTO',
pais.nome_pais AS 'PAIS'
FROM piloto
INNER JOIN pais
ON piloto.cod_pais = pais.cod_pais;

SELECT
nome_piloto AS 'PILOTO',
salario AS 'SALARIO'
FROM piloto
WHERE salario BETWEEN 70000 AND 100000;

SELECT
cod_pais,
AVG(salario) AS 'MEDIA SALARIAL'
FROM piloto
GROUP BY cod_pais;

SELECT DISTINCT salario
FROM piloto
ORDER BY salario ASC;

UPDATE piloto
SET salario = 120000
WHERE cod_piloto = 101;

UPDATE piloto
SET salario = 95000
WHERE cod_piloto = 102;

UPDATE piloto
SET salario = 80000
WHERE cod_piloto = 103;

UPDATE piloto
SET salario = 110000
WHERE cod_piloto = 104;

UPDATE piloto
SET salario = 70000
WHERE cod_piloto = 105;

UPDATE piloto
SET salario = 75000
WHERE cod_piloto = 106;

UPDATE piloto
SET salario = 85000
WHERE cod_piloto = 107;

UPDATE piloto
SET salario = 90000
WHERE cod_piloto = 108;

UPDATE piloto
SET salario = 100000
WHERE cod_piloto = 109;

UPDATE piloto
SET salario = 65000
WHERE cod_piloto = 110;

SELECT * FROM pais;

SELECT * FROM piloto;

SELECT * FROM gp;

