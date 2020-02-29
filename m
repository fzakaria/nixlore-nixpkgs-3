From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] build successfully on macOS
Date: Sat, 29 Feb 2020 03:35:30 +0000
Message-ID: <81347.patch.eba749e2fb20@nixpkgs.nixlore.dev>
In-Reply-To: <81347@nixpkgs.nixlore.dev>
References: <81347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81347/commits/eba749e2fb20c7ca2db32debd548bfe7dc17c018
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wasilibc/default.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix                 |  1 +
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index f9c12cff235b..7a93adb5845e 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, lib }:
+{ stdenv, llvm, fetchFromGitHub, lib }:
 
 stdenv.mkDerivation {
   name = "wasilibc-20200227";
@@ -9,14 +9,14 @@ stdenv.mkDerivation {
     sha256 = "0103bm6arj18sf8bm9lgj3b64aa2znflpjwca33jm83jpbf8h0ry";
   };
 
-  preBuild = ''
-    makeFlagsArray=( WASM_CFLAGS="-isystem sysroot/include -isystem ../sysroot/include" )
-  '';
+  makeFlagsArray = [
+    "WASM_CFLAGS=-O2 -DNDEBUG -U_FORTIFY_SOURCE -fno-pic -fno-stack-protector -isystem sysroot/include -isystem ../sysroot/include"
+  ];
 
   makeFlags = [
     "WASM_CC=${stdenv.cc.targetPrefix}cc"
-    "WASM_NM=${stdenv.cc.targetPrefix}nm"
-    "WASM_AR=${stdenv.cc.targetPrefix}ar"
+    "WASM_NM=${llvm}/bin/llvm-nm"
+    "WASM_AR=${llvm}/bin/llvm-ar"
     "INSTALL_DIR=${placeholder "out"}"
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e374f42f37d..6518566437cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11986,6 +11986,7 @@ in
   wasilibc = callPackage ../development/libraries/wasilibc {
     # stdenv = crossLibcStdenv;
     stdenv = llvmPackages_10.stdenv;
+    llvm = llvm_10;
   };
 
   # Only supported on Linux, using glibc
