From: "tbenst" <sol@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] changed to patched mkl w/ openmp
Date: Tue, 15 Jan 2019 23:17:07 +0000
Message-ID: <54016.patch.5e314a3975d8@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/5e314a3975d80af82b3f9062e6f539185dc07467
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia-mkl/shared.nix | 11 ++---------
 pkgs/top-level/all-packages.nix                 |  1 -
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/julia-mkl/shared.nix b/pkgs/development/compilers/julia-mkl/shared.nix
index 71f995aa4976..1dc3113926b1 100644
--- a/pkgs/development/compilers/julia-mkl/shared.nix
+++ b/pkgs/development/compilers/julia-mkl/shared.nix
@@ -12,7 +12,7 @@
 # standard library dependencies
 , curl, fftwSinglePrec, fftw, gmp, libgit2, mpfr, openlibm, openspecfun, pcre2
 # linear algebra
-, mkl, openmp
+, mkl
 # Darwin frameworks
 , CoreServices, ApplicationServices
 }:
@@ -75,13 +75,6 @@ stdenv.mkDerivation rec {
     sha256 = src_sha256;
   };
 
-  setupHook = pkgs.writeText "setup-hook.sh" ''
-    addOpenmp() {
-        addToSearchPath LD_LIBRARY_PATH ${openmp}/lib
-    }
-    addEnvHooks "$targetOffset" addOpenmp
-  '';
-
   prePatch = ''
     export PATH=$PATH:${cmake}/bin
     mkdir deps/srccache
@@ -113,7 +106,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fftw fftwSinglePrec gmp libgit2 libunwind mpfr
     pcre2.dev mkl openlibm openspecfun readline utf8proc
-    zlib openmp
+    zlib
   ]
   ++ stdenv.lib.optionals stdenv.isDarwin [CoreServices ApplicationServices]
   ;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 618b5b493dfb..1f54974994d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7131,7 +7131,6 @@ with pkgs;
   julia-mkl_10 = callPackage ../development/compilers/julia-mkl/1.0.nix {
     gmp = gmp6;
     inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
-    inherit (llvmPackages) openmp;
   };
 
   julia-mkl = julia-mkl_10;
