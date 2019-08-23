From: =?utf-8?q?Markus_M=C3=BCller?= <markus.mueller.1.g@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Incorporated all the remaining changes
Date: Fri, 23 Aug 2019 12:23:37 +0000
Message-ID: <67338.patch.7aca1fc852e2@nixpkgs.nixlore.dev>
In-Reply-To: <67338@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338/commits/7aca1fc852e246f758680133982977019ba4c973
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netcdf4/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
index 79617886290e..9c2dc88668a3 100644
--- a/pkgs/development/python-modules/netcdf4/default.nix
+++ b/pkgs/development/python-modules/netcdf4/default.nix
@@ -1,6 +1,7 @@
 { stdenv, lib, buildPythonPackage, fetchPypi, isPyPy
 , numpy, zlib, netcdf, hdf5, curl, libjpeg, cython, cftime
-, mpi4py ? null, openssh ? null }:
+, mpi4py ? null, openssh ? null
+}:
 assert (mpi4py != null) -> 
   openssh != null
   && hdf5.mpi == mpi4py.mpi 
@@ -45,7 +46,7 @@ buildPythonPackage rec {
 
   makeFlags = lib.optionals mpiSupport [ "CC=mpicc" "CXX=mpicxx" ];
 
-  checkPhase= ''
+  checkPhase = ''
     cd test
     rm tst_dap.py # does not fail in the nix-shell  
     python -m unittest tst_*.py
@@ -54,13 +55,12 @@ buildPythonPackage rec {
 
   # Variables used to configure the build process
   USE_NCCONFIG="0";
-  HDF5_DIR= lib.getDev hdf5;
+  HDF5_DIR = lib.getDev hdf5;
   NETCDF4_DIR="${netcdf}";
   CURL_DIR="${curl.dev}";
   JPEG_DIR="${libjpeg.dev}";
   
   passthru = {
-    mpiSupport = mpiSupport;
     inherit mpi mpiSupport;
   }; 
 
