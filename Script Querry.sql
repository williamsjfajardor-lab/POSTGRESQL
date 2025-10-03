--1. Listar por curso el total de inscripciones activas
/*
 Este query muestra el nombre de cada curso junto con el número total de inscripciones que tienen el estado de 'activo'. 
 */

SELECT
    c.nombre AS nombre_curso,
    COUNT(i.id) AS total_activas
FROM
    cursos c
JOIN
    inscripciones i ON c.id = i.curso_id
WHERE
    i.estado = 'activo'
GROUP BY
    c.nombre
ORDER BY
    total_activas DESC;


--2. Top 3 cursos con más inscripciones en los últimos 30 días
/*
 Este query identifica los tres cursos que han tenido la mayor cantidad de inscripciones realizadas en los últimos 30 días, ordenándolos de mayor a menor.
 */	

SELECT
    c.nombre AS nombre_curso,
    COUNT(i.id) AS total_inscripciones
FROM
    cursos c
JOIN
    inscripciones i ON c.id = i.curso_id
WHERE
    i.fecha >= CURRENT_DATE - INTERVAL '30 days' -- Filtra inscripciones de los últimos 30 días
GROUP BY
    c.nombre
ORDER BY
    total_inscripciones DESC
LIMIT 3;



--3. Usuarios que no tienen ninguna inscripción
/*
 Este query utiliza una LEFT JOIN y un filtro WHERE i.id IS NULL para encontrar a todos los usuarios que existen en la tabla usuarios pero que 
 no tienen ninguna entrada correspondiente en la tabla inscripciones.
 */	

SELECT
    u.id,
    u.nombre,
    u.email
FROM
    usuarios u
LEFT JOIN
    inscripciones i ON u.id = i.usuario_id
WHERE
    i.id IS NULL; -- i.id será NULL solo si no hay una coincidencia en la tabla inscripciones
    
   


