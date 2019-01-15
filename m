From: "tbenst" <sol@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] refactoring
Date: Tue, 15 Jan 2019 23:17:10 +0000
Message-ID: <54016.patch.b38f1fa599c7@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/b38f1fa599c72bd63013b6a66fda7488a2b6a70e
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/julia-mkl/shared.nix            | 45 ++++++++++++++++---
 1 file changed, 38 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/julia-mkl/shared.nix b/pkgs/development/compilers/julia-mkl/shared.nix
index 4f2579a4985c..eca13e0f0eed 100644
--- a/pkgs/development/compilers/julia-mkl/shared.nix
+++ b/pkgs/development/compilers/julia-mkl/shared.nix
@@ -12,13 +12,28 @@
 # standard library dependencies
 , curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
 # linear algebra
+#### # block for OpenBLAS
+/* , openblas */
+#### # block for MKL
 , mkl, llvmPackages
+####
+, arpack
 # Darwin frameworks
 , CoreServices, ApplicationServices
 }:
 
 with stdenv.lib;
 
+#### # block for openblas
+# All dependencies must use the same OpenBLAS.
+/* let
+  arpack_ = arpack;
+in
+let
+  arpack = arpack_.override { inherit openblas; };
+in */
+#### # block for MKL
+####
 
 let
   dsfmtVersion = "2.2.3";
@@ -104,8 +119,14 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    fftw fftwSinglePrec gmp libgit2 libunwind mpfr
-    pcre2.dev mkl llvmPackages.openmp openlibm openspecfun readline utf8proc
+    arpack fftw fftwSinglePrec gmp libgit2 libunwind mpfr
+    pcre2.dev
+    #### # block for openblas
+    /* openblas */
+    #### # block for MKL
+    mkl llvmPackages.openmp
+    ####
+    openlibm openspecfun readline utf8proc
     zlib
   ]
   ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
@@ -130,15 +151,19 @@ stdenv.mkDerivation rec {
       "prefix=$(out)"
       "SHELL=${stdenv.shell}"
 
+      "USE_SYSTEM_ARPACK=1"
+      #### # block for openblas
       /* "USE_SYSTEM_BLAS=1"
       "USE_BLAS64=${if openblas.blas64 then "1" else "0"}"
       "LIBBLAS=-lopenblas"
-      "LIBBLASNAME=libopenblas" */
-      "USE_INTEL_MKL=1"
-
-      /* "USE_SYSTEM_LAPACK=1"
+      "LIBBLASNAME=libopenblas"
+      "USE_SYSTEM_LAPACK=1"
       "LIBLAPACK=-lopenblas"
       "LIBLAPACKNAME=libopenblas" */
+      #### # block for MKL
+      "USE_INTEL_MKL=1"
+      ####
+
 
       "USE_SYSTEM_FFTW=1"
       "USE_SYSTEM_GMP=1"
@@ -163,7 +188,13 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = [ "-fPIC" ];
 
   LD_LIBRARY_PATH = makeLibraryPath [
-    fftw fftwSinglePrec gmp libgit2 mpfr mkl llvmPackages.openmp openlibm
+    arpack fftw fftwSinglePrec gmp libgit2 mpfr
+    #### # block for openblas
+    /* openblas */
+    #### # block for MKL
+    mkl llvmPackages.openmp
+    ####
+    openlibm
     openspecfun pcre2
   ];
 
