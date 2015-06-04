From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/43] julia03: remove unused dependencies
Date: Thu, 04 Jun 2015 23:05:24 +0000
Message-ID: <8182.patch.6f3dfc0cf886@nixpkgs.nixlore.dev>
In-Reply-To: <8182@nixpkgs.nixlore.dev>
References: <8182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8182/commits/6f3dfc0cf886643b3a5e79b2eb7dc412ab9dc833
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/0.3.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/julia/0.3.nix b/pkgs/development/compilers/julia/0.3.nix
index 560298243d23..9f228212a3b1 100644
--- a/pkgs/development/compilers/julia/0.3.nix
+++ b/pkgs/development/compilers/julia/0.3.nix
@@ -1,14 +1,11 @@
 { stdenv, fetchgit, gfortran, perl, m4, llvm, gmp, pcre, zlib
 , readline, fftwSinglePrec, fftw, libunwind, suitesparse, glpk, fetchurl
 , ncurses, patchelf, openblas, arpack
-, tcl, tk, xproto, libX11, git, mpfr, which, utf8proc
+, git, mpfr, which, utf8proc
 }:
 
 with stdenv.lib;
 
-let
-  realGcc = stdenv.cc.cc;
-in
 stdenv.mkDerivation rec {
   pname = "julia";
   version = "0.3.9";
@@ -43,7 +40,7 @@ stdenv.mkDerivation rec {
     [
       gfortran gmp pcre llvm readline zlib
       fftw fftwSinglePrec libunwind suitesparse glpk ncurses
-      arpack openblas tcl tk xproto libX11 mpfr utf8proc
+      arpack openblas mpfr utf8proc
     ];
 
   nativeBuildInputs = [ patchelf perl m4 which git ];
