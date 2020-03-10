From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] suitesparse: link against system metis
Date: Tue, 10 Mar 2020 19:38:20 +0000
Message-ID: <82274.patch.306cf6091ff2@nixpkgs.nixlore.dev>
In-Reply-To: <82274@nixpkgs.nixlore.dev>
References: <82274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82274/commits/306cf6091ff25523e8df31154ac6d82cb7747ce3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/suitesparse/default.nix         | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index 686efc6baf48..5786ae49ee57 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , gfortran
 , openblas
+, metis
 , cmake
 , fixDarwinDylibNames
 , gnum4
@@ -29,6 +30,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     openblas
+    metis
     gfortran.cc.lib
   ] ++ stdenv.lib.optional enableCuda cudatoolkit;
 
@@ -71,6 +73,7 @@ stdenv.mkDerivation rec {
     make library        \
         JOBS=$NIX_BUILD_CORES \
         BLAS=-lopenblas \
+        MY_METIS_LIB=-lmetis \
         LAPACK=""       \
         ${stdenv.lib.optionalString openblas.blas64 "CFLAGS=-DBLAS64"}
 
@@ -78,7 +81,9 @@ stdenv.mkDerivation rec {
     # Bundling is done by building the static libraries, extracting objects from
     # them and combining the objects into one shared library.
     mkdir -p static
-    make static JOBS=$NIX_BUILD_CORES AR_TARGET=$(pwd)/static/'$(LIBRARY).a'
+    make static JOBS=$NIX_BUILD_CORES \
+        MY_METIS_LIB=-lmetis \
+        AR_TARGET=$(pwd)/static/'$(LIBRARY).a'
     (
         cd static
         for i in lib*.a; do
