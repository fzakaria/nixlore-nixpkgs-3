From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] llvm: Build the LLVMgold.so plugin for ld.gold &c.
Date: Sat, 01 Jun 2013 14:13:23 +0000
Message-ID: <583.patch.d7dcee04abf2@nixpkgs.nixlore.dev>
In-Reply-To: <583@nixpkgs.nixlore.dev>
References: <583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583/commits/d7dcee04abf2e3329d25dfbd490b10811055da52
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 1e53256a2405..b0925d49bf01 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchurl, perl, groff, cmake, python, libffi }:
+{ stdenv, fetchurl, perl, groff, cmake, python, libffi, binutils_gold }:
 
 let version = "3.2"; in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "llvm-${version}";
 
   src = fetchurl {
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
                then "export DYLD_LIBRARY_PATH='$DYLD_LIBRARY_PATH:'`pwd`/lib"
                else "export LD_LIBRARY_PATH='$LD_LIBRARY_PATH:'`pwd`/lib" );
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ]
+  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" "-DLLVM_BINUTILS_INCDIR=${binutils_gold}/include" ]
     ++ stdenv.lib.optional (!stdenv.isDarwin) [ "-DBUILD_SHARED_LIBS=ON" ];
 
   enableParallelBuilding = true;
