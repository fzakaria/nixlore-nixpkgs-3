From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.cvxopt: fix transient test error
Date: Tue, 03 Jul 2018 15:19:57 +0000
Message-ID: <42918.patch.b9ea36e38b97@nixpkgs.nixlore.dev>
In-Reply-To: <42918@nixpkgs.nixlore.dev>
References: <42918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42918/commits/b9ea36e38b973911403c75fd3eed2243c279780d
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/cvxopt/cvxopt/issues/122 for more info.
---
 .../python-modules/cvxopt/default.nix         | 28 +++++++++++++++++--
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index e17bd38da02b..9cd50d129010 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -1,9 +1,13 @@
-{ lib
+{ stdenv
+, lib
+, symlinkJoin
 , buildPythonPackage
 , fetchPypi
 , isPyPy
 , python
 , openblasCompat # build segfaults with regular openblas
+, liblapack # not openblas's lapack because of https://github.com/cvxopt/cvxopt/issues/122
+, gfortran
 , suitesparse
 , glpk ? null
 , gsl ? null
@@ -13,6 +17,23 @@
 , withFftw ? true
 }:
 
+let
+  # cvxopt expects the blas provider and the lapack provider to have the same
+  # prefix
+  library_dirs = symlinkJoin {
+    name = "openblas-liblapack-join";
+    paths = [
+      openblasCompat
+      liblapack
+      # needs to be in the same prefix if liblapack is used
+      # not needed for openblas
+      # FIXME revert to openblas once https://github.com/cvxopt/cvxopt/issues/122
+      # is fixed. This symlinkJoin won't be needed anymore then.
+      # Also set doCheck = true then.
+      gfortran.cc.lib
+    ];
+  };
+in
 buildPythonPackage rec {
   pname = "cvxopt";
   version = "1.2.0";
@@ -27,9 +48,9 @@ buildPythonPackage rec {
   # similar to Gsl, glpk, fftw there is also a dsdp interface
   # but dsdp is not yet packaged in nixpkgs
   preConfigure = ''
-    export CVXOPT_BLAS_LIB_DIR=${openblasCompat}/lib
+    export CVXOPT_BLAS_LIB_DIR=${library_dirs}/lib
     export CVXOPT_BLAS_LIB=openblas
-    export CVXOPT_LAPACK_LIB=openblas
+    export CVXOPT_LAPACK_LIB=${if stdenv.isAarch64 then "openblas" else "lapack"} # aarch64 can't build lapack
     export CVXOPT_SUITESPARSE_LIB_DIR=${suitesparse}/lib
     export CVXOPT_SUITESPARSE_INC_DIR=${suitesparse}/include
   '' + lib.optionalString withGsl ''
@@ -46,6 +67,7 @@ buildPythonPackage rec {
     export CVXOPT_FFTW_INC_DIR=${fftw.dev}/include
   '';
 
+  doCheck = ! stdenv.isAarch64; # https://github.com/cvxopt/cvxopt/issues/122
   checkPhase = ''
     ${python.interpreter} -m unittest discover -s tests
   '';
