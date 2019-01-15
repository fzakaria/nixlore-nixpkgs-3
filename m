From: "tbenst" <sol@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] fix openmp
Date: Tue, 15 Jan 2019 23:17:09 +0000
Message-ID: <54016.patch.a9797d583921@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/a9797d583921bd8c3d1c557238565e91b18fa5d4
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia-mkl/shared.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/julia-mkl/shared.nix b/pkgs/development/compilers/julia-mkl/shared.nix
index 1dc3113926b1..4f2579a4985c 100644
--- a/pkgs/development/compilers/julia-mkl/shared.nix
+++ b/pkgs/development/compilers/julia-mkl/shared.nix
@@ -12,7 +12,7 @@
 # standard library dependencies
 , curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
 # linear algebra
-, mkl
+, mkl, llvmPackages
 # Darwin frameworks
 , CoreServices, ApplicationServices
 }:
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     fftw fftwSinglePrec gmp libgit2 libunwind mpfr
-    pcre2.dev mkl openlibm openspecfun readline utf8proc
+    pcre2.dev mkl llvmPackages.openmp openlibm openspecfun readline utf8proc
     zlib
   ]
   ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
@@ -163,7 +163,7 @@ stdenv.mkDerivation rec {
   NIX_CFLAGS_COMPILE = [ "-fPIC" ];
 
   LD_LIBRARY_PATH = makeLibraryPath [
-    fftw fftwSinglePrec gmp libgit2 mpfr mkl openlibm
+    fftw fftwSinglePrec gmp libgit2 mpfr mkl llvmPackages.openmp openlibm
     openspecfun pcre2
   ];
 
