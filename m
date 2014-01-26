From: "Vladimir Still" <xstill@fi.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] LLVM: Allow building gold plugins together with llvm 3.{1,2}.
Date: Sun, 26 Jan 2014 22:38:14 +0000
Message-ID: <1607.patch.3209170626f7@nixpkgs.nixlore.dev>
In-Reply-To: <1607@nixpkgs.nixlore.dev>
References: <1607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1607/commits/3209170626f760d0c093969ccbadabca475b9d62
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/3.1/default.nix |  9 ++++++---
 pkgs/development/compilers/llvm/3.2/default.nix | 10 +++++++---
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/3.1/default.nix b/pkgs/development/compilers/llvm/3.1/default.nix
index 204c080b871a..81c0dea97c52 100644
--- a/pkgs/development/compilers/llvm/3.1/default.nix
+++ b/pkgs/development/compilers/llvm/3.1/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl, groff, cmake, python }:
+{ stdenv, fetchurl, perl, groff, cmake, python, binutils }:
 
 let version = "3.1"; in
 
@@ -12,7 +12,10 @@ stdenv.mkDerivation {
 
   buildInputs = [ perl groff cmake python ];
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DLLVM_BINUTILS_INCDIR=${binutils}/include"
+  ];
 
   enableParallelBuilding = true;
 
@@ -20,7 +23,7 @@ stdenv.mkDerivation {
     homepage = http://llvm.org/;
     description = "Collection of modular and reusable compiler and toolchain technologies";
     license = "BSD";
-    maintainers = with stdenv.lib.maintainers; [viric shlevy raskin];
+    maintainers = with stdenv.lib.maintainers; [viric shlevy raskin vlstill];
     platforms = with stdenv.lib.platforms; all;
   };
 }
diff --git a/pkgs/development/compilers/llvm/3.2/default.nix b/pkgs/development/compilers/llvm/3.2/default.nix
index 59e2bdc5509a..e29722f3ca92 100644
--- a/pkgs/development/compilers/llvm/3.2/default.nix
+++ b/pkgs/development/compilers/llvm/3.2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, perl, groff, cmake, python, libffi }:
+{ stdenv, fetchurl, perl, groff, cmake, python, libffi, binutils }:
 
 let version = "3.2"; in
 
@@ -21,7 +21,11 @@ stdenv.mkDerivation {
   # created binaries need to be run before installation... I coudn't find a better way
   preBuild = ''export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:"`pwd`/lib'';
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" "-DBUILD_SHARED_LIBS=ON" ];
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DLLVM_BINUTILS_INCDIR=${binutils}/include"
+  ];
 
   enableParallelBuilding = true;
   #doCheck = true; # tests are broken, don't know why
@@ -30,7 +34,7 @@ stdenv.mkDerivation {
     homepage = http://llvm.org/;
     description = "Collection of modular and reusable compiler and toolchain technologies";
     license = "BSD";
-    maintainers = with stdenv.lib.maintainers; [viric shlevy raskin];
+    maintainers = with stdenv.lib.maintainers; [viric shlevy raskin vlstill];
     platforms = with stdenv.lib.platforms; all;
   };
 }
