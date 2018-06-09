From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb, mariadb.connector-c: fix source URLs
Date: Sat, 09 Jun 2018 20:31:51 +0000
Message-ID: <41767.patch.7cdeef91fbd2@nixpkgs.nixlore.dev>
In-Reply-To: <41767@nixpkgs.nixlore.dev>
References: <41767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41767/commits/7cdeef91fbd2dd3a1a5aed82d32242b561c00811
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mariadb.org appears to be down; mariadb.com and github still have the source
tarballs, though.
---
 pkgs/servers/sql/mariadb/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index fea5583ea591..a0a8ef5c1cd7 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, pkgconfig, ncurses, zlib, xz, lzo, lz4, bzip2, snappy
+{ stdenv, fetchurl, fetchgit, cmake, pkgconfig, ncurses, zlib, xz, lzo, lz4, bzip2, snappy
 , libiconv, openssl, pcre, boost, judy, bison, libxml2
 , libaio, libevent, groff, jemalloc, cracklib, systemd, numactl, perl
 , fixDarwinDylibNames, cctools, CoreServices
@@ -18,7 +18,7 @@ common = rec { # attributes common to both builds
   version = "10.2.15";
 
   src = fetchurl {
-    url    = "https://downloads.mariadb.org/f/mariadb-${version}/source/mariadb-${version}.tar.gz";
+    url    = "https://downloads.mariadb.com/MariaDB/mariadb-${version}/source/mariadb-${version}.tar.gz";
     sha256 = "04ds6vkb7k2lqpcdz663z4ll1jx1zz2hqxz5nj7gs8pwb18j1pik";
     name   = "mariadb-${version}.tar.gz";
   };
@@ -78,7 +78,7 @@ common = rec { # attributes common to both builds
 
   meta = with stdenv.lib; {
     description = "An enhanced, drop-in replacement for MySQL";
-    homepage    = https://mariadb.org/;
+    homepage    = https://mariadb.com/;
     license     = licenses.gpl2;
     maintainers = with maintainers; [ thoughtpolice wkennington ];
     platforms   = platforms.all;
@@ -169,10 +169,10 @@ connector-c = stdenv.mkDerivation rec {
   name = "mariadb-connector-c-${version}";
   version = "2.3.5";
 
-  src = fetchurl {
-    url = "https://downloads.mariadb.org/interstitial/connector-c-${version}/mariadb-connector-c-${version}-src.tar.gz/from/http%3A//ftp.hosteurope.de/mirror/archive.mariadb.org/?serve";
-    sha256 = "0vvlfs56hxin130vh8pcs5w7jpv1yc6g76bhpzg88hnp4v1z8frg";
-    name   = "mariadb-connector-c-${version}-src.tar.gz";
+  src = fetchgit {
+    url = https://github.com/MariaDB/mariadb-connector-c;
+    rev = "v_${version}";
+    sha256 = "12ppc1rkykm1x61pavmprmbis3zccr8kwcygpdkzw8dmryzz4n4q";
   };
 
   # outputs = [ "dev" "out" ]; FIXME: cmake variables don't allow that < 3.0
