From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] netcdf: enabled HDF5, DAP, UDUNITS, and shared library
Date: Sat, 22 Nov 2014 02:40:16 +0000
Message-ID: <5078.patch.f8debf60f49c@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078/commits/f8debf60f49c6a890d5f19cebe27770cbe8047b5
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
index b67dcafb0f93..2512c17ae924 100644
--- a/pkgs/development/libraries/netcdf/default.nix
+++ b/pkgs/development/libraries/netcdf/default.nix
@@ -1,4 +1,7 @@
-{ stdenv, fetchurl, zlib, hdf5 }:
+{ stdenv, fetchurl,
+  zlib, hdf5,
+  curl # for DAP
+}:
     
 stdenv.mkDerivation rec {
     name = "netcdf-4.3.2";
@@ -6,5 +9,15 @@ stdenv.mkDerivation rec {
         url = "http://www.unidata.ucar.edu/downloads/netcdf/ftp/${name}.tar.gz";
         sha256 = "57086b4383ce9232f05aad70761c2a6034b1a0c040260577d369b3bbfe6d248e";
     };
-    buildInputs = [zlib hdf5]; 
+
+    buildInputs = [
+        zlib hdf5 curl
+    ];
+
+    configureFlags = [
+        "--enable-netcdf-4"
+        "--enable-dap"
+        "--with-udunits"
+        "--enable-shared"
+    ];
 }
