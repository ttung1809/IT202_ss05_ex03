-- Input từ hệ thống
-- min_trust_score (có thể do admin nhập)

-- Bước 1: Validate input
-- Nếu min_trust_score < 0 thì set lại = 0 (chặn bẫy)
-- Nếu min_trust_score > 100 thì set = 100 (optional)

-- IF min_trust_score < 0 THEN
--     min_trust_score = 0
-- END IF

-- Bước 2: Query lọc tài xế
-- Điều kiện:
-- 1. status = 'AVAILABLE'
-- 2. trust_score >= min_trust_score

-- Bước 3: Sắp xếp
-- Ưu tiên:
-- 1. distance_km tăng dần (gần nhất)
-- 2. trust_score giảm dần (uy tín cao hơn)

-- Giả sử biến đầu vào (MySQL có thể dùng SET)
SET @min_trust_score = -10;

-- Fix bẫy dữ liệu
SET @min_trust_score = 
    CASE 
        WHEN @min_trust_score < 0 THEN 0
        WHEN @min_trust_score > 100 THEN 100
        ELSE @min_trust_score
    END;

-- Query chính
SELECT 
    driver_id,
    driver_name,
    status,
    trust_score,
    distance_km
FROM Drivers
WHERE 
    status = 'AVAILABLE'                         -- chỉ lấy tài xế đang rảnh
    AND trust_score >= @min_trust_score          -- lọc theo độ uy tín
ORDER BY 
    distance_km ASC,                             -- gần nhất lên trước
    trust_score DESC;                            -- nếu bằng khoảng cách thì ưu tiên uy tín cao