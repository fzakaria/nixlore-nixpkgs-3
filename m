From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] ispc: 20151128 -> 1.9.1, fix build
Date: Tue, 16 Aug 2016 22:19:55 +0000
Message-ID: <17783.patch.2852b6e7b7d9@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/2852b6e7b7d9c6393873c57853e5ab7509003b21
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ispc/default.nix | 21 ++++++++++----------
 pkgs/development/compilers/ispc/gcc5.patch  | 22 ---------------------
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 11 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/development/compilers/ispc/gcc5.patch

diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
index 08f0d7e06b13..c71f39749c36 100644
--- a/pkgs/development/compilers/ispc/default.nix
+++ b/pkgs/development/compilers/ispc/default.nix
@@ -1,10 +1,10 @@
-{stdenv, fetchFromGitHub, which, m4, python, bison, flex, llvmPackages}:
+{stdenv, fetchFromGitHub, which, m4, python, bison, flex, llvmPackages, clangWrapSelf}:
 
-# TODO: patch LLVM so Knights Landing works better (patch included in ispc github)
+# TODO: patch LLVM so Skylake-EX works better (patch included in ispc github) - needed for LLVM 3.9?
 
 stdenv.mkDerivation rec {
-  version = "20151128";
-  rev = "d3020580ff18836de2d4cae18901980b551d9d01";
+  version = "1.9.1";
+  rev = "v${version}";
 
   name = "ispc-${version}";
 
@@ -12,10 +12,10 @@ stdenv.mkDerivation rec {
     owner = "ispc";
     repo = "ispc";
     inherit rev;
-    sha256 = "15qi22qvmlx3jrhrf3rwl0y77v66prpan6qb66a55dw3pw2d4jvn";
+    sha256 = "1wwsyvn44hd5iyi5779l5378x096307slpyl29wrsmfp66796693";
   };
 
-  enableParallelBuilding = false;
+  enableParallelBuilding = true;
 
   doCheck = true;
 
@@ -26,12 +26,9 @@ stdenv.mkDerivation rec {
     bison
     flex
     llvm
-    clang
+    llvmPackages.clang-unwrapped # we need to link against libclang, so we need the unwrapped
   ];
 
-  # https://github.com/ispc/ispc/pull/1190
-  patches = [ ./gcc5.patch ];
-
   postPatch = "sed -i -e 's/\\/bin\\///g' -e 's/-lcurses/-lncurses/g' Makefile";
 
   installPhase = ''
@@ -41,10 +38,12 @@ stdenv.mkDerivation rec {
 
   checkPhase = ''
     export ISPC_HOME=$PWD
-    python run_tests.py
+    PATH=${llvmPackages.clang}/bin:$PATH python run_tests.py --non-interactive
   '';
 
   makeFlags = [
+    "CXX=${llvmPackages.clang}/bin/clang++"
+    "CLANG=${llvmPackages.clang}/bin/clang"
     "CLANG_INCLUDE=${llvmPackages.clang-unwrapped}/include"
     ];
 
diff --git a/pkgs/development/compilers/ispc/gcc5.patch b/pkgs/development/compilers/ispc/gcc5.patch
deleted file mode 100644
index 4f2b7b682fee..000000000000
--- a/pkgs/development/compilers/ispc/gcc5.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/cbackend.cpp b/cbackend.cpp
-index 3552205..9c05824 100644
---- a/cbackend.cpp
-+++ b/cbackend.cpp
-@@ -1641,7 +1641,7 @@ void CWriter::printConstant(llvm::Constant *CPV, bool Static) {
-         V = Tmp.convertToDouble();
-       }
-
--      if (isnan(V)) {
-+      if (std::isnan(V)) {
-         // The value is NaN
-
-         // FIXME the actual NaN bits should be emitted.
-@@ -1665,7 +1665,7 @@ void CWriter::printConstant(llvm::Constant *CPV, bool Static) {
-         else
-           Out << "LLVM_NAN" << (Val == QuietNaN ? "" : "S") << "(\""
-               << Buffer << "\") /*nan*/ ";
--      } else if (isinf(V)) {
-+      } else if (std::isinf(V)) {
-         // The value is Inf
-         if (V < 0) Out << '-';
-         Out << "LLVM_INF" <<
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e4788988bbc..9f5280093465 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7756,7 +7756,7 @@ in
   isocodes = callPackage ../development/libraries/iso-codes { };
 
   ispc = callPackage ../development/compilers/ispc {
-    llvmPackages = llvmPackages_37;
+    llvmPackages = llvmPackages_39;
   };
 
   itk = callPackage ../development/libraries/itk { };
