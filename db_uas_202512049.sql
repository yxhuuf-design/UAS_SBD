-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 25, 2026 at 06:31 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_uas_202512049`
--

-- --------------------------------------------------------

--
-- Table structure for table `detail_transaksi`
--

CREATE TABLE `detail_transaksi` (
  `id_detail` int NOT NULL,
  `id_transaksi` int NOT NULL,
  `id_produk` int NOT NULL,
  `qty` int NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ;

--
-- Dumping data for table `detail_transaksi`
--

INSERT INTO `detail_transaksi` (`id_detail`, `id_transaksi`, `id_produk`, `qty`, `subtotal`) VALUES
(1, 1, 1, 1, 75000.00),
(2, 1, 2, 1, 36000.00),
(3, 2, 3, 3, 54000.00),
(4, 3, 1, 1, 75000.00),
(5, 3, 6, 5, 17500.00),
(6, 4, 4, 1, 25000.00),
(7, 4, 5, 1, 12000.00),
(8, 5, 1, 2, 150000.00),
(9, 5, 3, 1, 18000.00),
(10, 5, 6, 4, 14000.00),
(11, 6, 4, 1, 25000.00),
(12, 6, 5, 1, 12000.00),
(13, 6, 6, 3, 10500.00);

-- --------------------------------------------------------

--
-- Table structure for table `kasir`
--

CREATE TABLE `kasir` (
  `id_kasir` int NOT NULL,
  `nama_kasir` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `shift` enum('Pagi','Siang','Malam') NOT NULL DEFAULT 'Pagi'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kasir`
--

INSERT INTO `kasir` (`id_kasir`, `nama_kasir`, `username`, `shift`) VALUES
(1, 'Fajar Nugroho', 'fajar_k1', 'Pagi'),
(2, 'Nadia Putri', 'nadia_k2', 'Siang'),
(3, 'Hendra Gunawan', 'hendra_k3', 'Malam'),
(4, 'Rina Marlina', 'rina_k4', 'Pagi'),
(5, 'Dimas Saputra', 'dimas_k5', 'Siang');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id_pelanggan` int NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `no_hp` varchar(15) NOT NULL,
  `alamat` varchar(150) DEFAULT 'Bontang'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id_pelanggan`, `nama_pelanggan`, `no_hp`, `alamat`) VALUES
(1, 'Budi Santoso', '081234567801', 'Jl. Ahmad Yani, Bontang'),
(2, 'Siti Aminah', '081234567802', 'Jl. Bhayangkara, Bontang'),
(3, 'Rizky Pratama', '081234567803', 'Jl. Imam Bonjol, Bontang'),
(4, 'Dewi Lestari', '081234567804', 'Jl. MT Haryono, Bontang'),
(5, 'Andi Wijaya', '081234567805', 'Jl. Pupuk Raya, Bontang');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id_produk` int NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `stok` int NOT NULL DEFAULT '0'
) ;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id_produk`, `kode_produk`, `nama_produk`, `kategori`, `harga`, `stok`) VALUES
(1, 'PRD-01', 'Beras Premium 5kg', 'Sembako', 75000.00, 40),
(2, 'PRD-02', 'Minyak Goreng 2L', 'Sembako', 36000.00, 50),
(3, 'PRD-03', 'Gula Pasir 1kg', 'Sembako', 18000.00, 60),
(4, 'PRD-04', 'Kopi Bubuk 250g', 'Minuman', 25000.00, 35),
(5, 'PRD-05', 'Teh Celup Box', 'Minuman', 12000.00, 45),
(6, 'PRD-06', 'Mie Instan Goreng', 'Makanan', 3500.00, 120);

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id_transaksi` int NOT NULL,
  `no_nota` varchar(30) NOT NULL,
  `tgl_transaksi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `id_pelanggan` int NOT NULL,
  `id_kasir` int NOT NULL,
  `total_bayar` decimal(12,2) NOT NULL DEFAULT '0.00',
  `metode_bayar` enum('Tunai','QRIS','Transfer') NOT NULL DEFAULT 'Tunai'
) ;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id_transaksi`, `no_nota`, `tgl_transaksi`, `id_pelanggan`, `id_kasir`, `total_bayar`, `metode_bayar`) VALUES
(1, 'TRX-20261201-01', '2026-12-01 09:15:00', 1, 1, 111000.00, 'QRIS'),
(2, 'TRX-20261201-02', '2026-12-01 11:30:00', 2, 1, 54000.00, 'Tunai'),
(3, 'TRX-20261202-01', '2026-12-02 14:20:00', 3, 2, 92500.00, 'Transfer'),
(4, 'TRX-20261202-02', '2026-12-02 16:45:00', 4, 2, 37000.00, 'QRIS'),
(5, 'TRX-20261203-01', '2026-12-03 19:10:00', 5, 3, 183000.00, 'Tunai'),
(6, 'TRX-20261203-02', '2026-12-03 20:05:00', 1, 3, 47000.00, 'QRIS');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_rekap_kasir`
-- (See below for the actual view)
--
CREATE TABLE `v_rekap_kasir` (
`id_kasir` int
,`nama_kasir` varchar(100)
,`shift` enum('Pagi','Siang','Malam')
,`jumlah_transaksi` bigint
,`total_omzet` decimal(34,2)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `fk_detail_transaksi` (`id_transaksi`),
  ADD KEY `fk_detail_produk` (`id_produk`);

--
-- Indexes for table `kasir`
--
ALTER TABLE `kasir`
  ADD PRIMARY KEY (`id_kasir`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id_pelanggan`),
  ADD UNIQUE KEY `no_hp` (`no_hp`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id_produk`),
  ADD UNIQUE KEY `kode_produk` (`kode_produk`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id_transaksi`),
  ADD UNIQUE KEY `no_nota` (`no_nota`),
  ADD KEY `fk_transaksi_pelanggan` (`id_pelanggan`),
  ADD KEY `fk_transaksi_kasir` (`id_kasir`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kasir`
--
ALTER TABLE `kasir`
  MODIFY `id_kasir` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id_pelanggan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id_produk` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id_transaksi` int NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Structure for view `v_rekap_kasir`
--
DROP TABLE IF EXISTS `v_rekap_kasir`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_rekap_kasir`  AS SELECT `k`.`id_kasir` AS `id_kasir`, `k`.`nama_kasir` AS `nama_kasir`, `k`.`shift` AS `shift`, count(`t`.`id_transaksi`) AS `jumlah_transaksi`, coalesce(sum(`t`.`total_bayar`),0) AS `total_omzet` FROM (`kasir` `k` left join `transaksi` `t` on((`k`.`id_kasir` = `t`.`id_kasir`))) GROUP BY `k`.`id_kasir`, `k`.`nama_kasir`, `k`.`shift` ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_transaksi`
--
ALTER TABLE `detail_transaksi`
  ADD CONSTRAINT `fk_detail_produk` FOREIGN KEY (`id_produk`) REFERENCES `produk` (`id_produk`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_detail_transaksi` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi` (`id_transaksi`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `fk_transaksi_kasir` FOREIGN KEY (`id_kasir`) REFERENCES `kasir` (`id_kasir`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_transaksi_pelanggan` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
