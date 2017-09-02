From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ispc: use libcxxStdenv
Date: Sat, 02 Sep 2017 17:08:48 +0000
Message-ID: <28898.patch.8bb1b65bc323@nixpkgs.nixlore.dev>
In-Reply-To: <28898@nixpkgs.nixlore.dev>
References: <28898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28898/commits/8bb1b65bc323131b0956e22f64dd4c92cababa93
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ispc/default.nix | 20 +++++++++-----------
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
index 6bc7f66ca299..99095213ab2c 100644
--- a/pkgs/development/compilers/ispc/default.nix
+++ b/pkgs/development/compilers/ispc/default.nix
@@ -1,5 +1,5 @@
-{stdenv, fetchFromGitHub, bash, which, m4, python, bison, flex, llvmPackages, clangWrapSelf,
-testedTargets ? ["sse2" "host"] # the default test target is sse4, but that is not supported by all Hydra agents
+{stdenv, fetchFromGitHub, bash, which, m4, python, bison, flex, llvmPackages,
+testedTargets ? ["sse2" "host"], ncurses
 }:
 
 # TODO: patch LLVM so Skylake-EX works better (patch included in ispc github) - needed for LLVM 3.9?
@@ -24,14 +24,18 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  buildInputs = with llvmPackages; [
+  buildInputs = [
     which
     m4
     python
+    llvmPackages.llvm
+    llvmPackages.clang
     bison
     flex
-    llvm
-    llvmPackages.clang-unwrapped # we need to link against libclang, so we need the unwrapped
+    ncurses
+  ];
+  makeFlags = [
+    "CLANG_INCLUDE=${llvmPackages.clang-unwrapped}/include"
   ];
 
   postPatch = "sed -i -e 's/\\/bin\\///g' -e 's/-lcurses/-lncurses/g' Makefile";
@@ -59,12 +63,6 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  makeFlags = [
-    "CXX=${llvmPackages.clang}/bin/clang++"
-    "CLANG=${llvmPackages.clang}/bin/clang"
-    "CLANG_INCLUDE=${llvmPackages.clang-unwrapped}/include"
-    ];
-
   meta = with stdenv.lib; {
     homepage = https://ispc.github.io/ ;
     description = "Intel 'Single Program, Multiple Data' Compiler, a vectorised language";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 431321452fc2..0ea0c439d605 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8473,6 +8473,7 @@ with pkgs;
   isocodes = callPackage ../development/libraries/iso-codes { };
 
   ispc = callPackage ../development/compilers/ispc {
+    stdenv = libcxxStdenv;
     llvmPackages = llvmPackages_39;
   };
 
