From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] restore Linux build
Date: Sat, 29 Feb 2020 03:35:31 +0000
Message-ID: <81347.patch.81a323b47a6d@nixpkgs.nixlore.dev>
In-Reply-To: <81347@nixpkgs.nixlore.dev>
References: <81347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81347/commits/81a323b47a6dd6e18d3b5ba9beaa333ed71d6435
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wasilibc/default.nix | 15 ++++++++++-----
 pkgs/top-level/all-packages.nix                 |  5 ++---
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index 7a93adb5845e..a0918f0b9936 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, llvm, fetchFromGitHub, lib }:
+{ stdenv, llvm-tools, fetchFromGitHub, lib }:
 
 stdenv.mkDerivation {
   name = "wasilibc-20200227";
@@ -9,14 +9,19 @@ stdenv.mkDerivation {
     sha256 = "0103bm6arj18sf8bm9lgj3b64aa2znflpjwca33jm83jpbf8h0ry";
   };
 
-  makeFlagsArray = [
+  makeFlagsArray = stdenv.lib.optional stdenv.cc.isClang [
     "WASM_CFLAGS=-O2 -DNDEBUG -U_FORTIFY_SOURCE -fno-pic -fno-stack-protector -isystem sysroot/include -isystem ../sysroot/include"
   ];
 
-  makeFlags = [
+  makeFlags = if stdenv.cc.isClang then [
     "WASM_CC=${stdenv.cc.targetPrefix}cc"
-    "WASM_NM=${llvm}/bin/llvm-nm"
-    "WASM_AR=${llvm}/bin/llvm-ar"
+    "WASM_NM=${llvm-tools}/bin/llvm-nm"
+    "WASM_AR=${llvm-tools}/bin/llvm-ar"
+    "INSTALL_DIR=${placeholder "out"}"
+  ] else [
+    "WASM_CC=${stdenv.cc.targetPrefix}cc"
+    "WASM_NM=${stdenv.cc.targetPrefix}nm"
+    "WASM_AR=${stdenv.cc.targetPrefix}ar"
     "INSTALL_DIR=${placeholder "out"}"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6518566437cc..4367e712c209 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11984,9 +11984,8 @@ in
     else null;
 
   wasilibc = callPackage ../development/libraries/wasilibc {
-    # stdenv = crossLibcStdenv;
-    stdenv = llvmPackages_10.stdenv;
-    llvm = llvm_10;
+    stdenv = if stdenv.cc.isClang then llvmPackages_10.stdenv else crossLibcStdenv;
+    llvm-tools = llvm_10;
   };
 
   # Only supported on Linux, using glibc
