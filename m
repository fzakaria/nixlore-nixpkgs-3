From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] WIP: libc++ 8: Support Windows
Date: Thu, 31 Oct 2019 13:31:28 +0000
Message-ID: <72366.patch.bb6a452147ba@nixpkgs.nixlore.dev>
In-Reply-To: <72366@nixpkgs.nixlore.dev>
References: <72366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72366/commits/bb6a452147bab2f55a393d49e9807ac8442b41af
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/8/default.nix | 16 +++++----
 .../compilers/llvm/8/libunwind.nix            | 35 +++++++++++++++++++
 2 files changed, 44 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/8/libunwind.nix

diff --git a/pkgs/development/compilers/llvm/8/default.nix b/pkgs/development/compilers/llvm/8/default.nix
index 109f70c68b16..bdb43e5ae22c 100644
--- a/pkgs/development/compilers/llvm/8/default.nix
+++ b/pkgs/development/compilers/llvm/8/default.nix
@@ -58,7 +58,7 @@ let
     libclang = tools.clang-unwrapped.lib;
 
     clang = if stdenv.cc.isGNU then tools.libstdcxxClang
-      else  if stdenv.targetPlatform.isWindows then tools.msvcxxrtClang
+      else  if (with stdenv.targetPlatform; isWindows && !isMinGW) then tools.msvcxxrtClang
       else tools.libcxxClang;
 
     libstdcxxClang = wrapCCWith rec {
@@ -102,23 +102,25 @@ let
 
     bintools = callPackage ./bintools.nix {};
 
-    lldClang = wrapCCWith rec {
+    lldClang = let
+      enableCxx = with stdenv.targetPlatform; !isWindows || isMinGW;
+      enableCxxExceptions = enableCxx && !stdenv.targetPlatform.isWasm;
+    in if !enableCxx then tools.lldClangNoLibcxx else wrapCCWith rec {
       cc = tools.clang-unwrapped;
-      libcxx = if stdenv.targetPlatform.isWindows then null else targetLlvmLibraries.libcxx;
+      libcxx = targetLlvmLibraries.libcxx;
       bintools = wrapBintoolsWith {
         inherit (tools) bintools;
       };
-      extraPackages = stdenv.lib.optionals (!stdenv.targetPlatform.isWindows) [
+      extraPackages = [
         targetLlvmLibraries.libcxxabi
-      ] ++ [
         targetLlvmLibraries.compiler-rt
-      ] ++ lib.optionals (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isWindows) [
+      ] ++ lib.optionals enableCxxExceptions [
         targetLlvmLibraries.libunwind
       ];
       extraBuildCommands = ''
         echo "-rtlib=compiler-rt -Wno-unused-command-line-argument" >> $out/nix-support/cc-cflags
         echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
-      '' + lib.optionalString (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isWindows) ''
+      '' + lib.optionalString enableCxxExceptions ''
         echo "--unwindlib=libunwind" >> $out/nix-support/cc-cflags
       '' + lib.optionalString stdenv.targetPlatform.isWasm ''
         echo "-fno-exceptions" >> $out/nix-support/cc-cflags
diff --git a/pkgs/development/compilers/llvm/8/libunwind.nix b/pkgs/development/compilers/llvm/8/libunwind.nix
new file mode 100644
index 000000000000..35a73411b6e5
--- /dev/null
+++ b/pkgs/development/compilers/llvm/8/libunwind.nix
@@ -0,0 +1,35 @@
+{ stdenv, version, fetch, cmake, fetchpatch, enableShared ? true }:
+
+stdenv.mkDerivation {
+  pname = "libunwind";
+  inherit version;
+
+  src = fetch "libunwind" "0vhgcgzsb33l83qaikrkj87ypqb48mi607rccczccwiiv8ficw0q";
+
+  nativeBuildInputs = [ cmake ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/llvm-mirror/libunwind/commit/34a45c630d4c79af403661d267db42fbe7de1178.patch";
+      sha256 = "0n0pv6jvcky8pn3srhrf9x5kbnd0d2kia9xlx2g590f5q0bgwfhv";
+    })
+    (fetchpatch {
+      url = "https://github.com/llvm-mirror/libunwind/commit/e050272d2eb57eb4e56a37b429a61df2ebb8aa3e.patch";
+      sha256 = "1sxyx5xnax8k713jjcxgq3jq3cpnxygs2rcdf5vfja0f2k9jzldl";
+    })
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = stdenv.lib.optionals stdenv.hostPlatform.isMinGW [
+    # Taken from https://github.com/mstorsjo/llvm-mingw/blob/master/build-libcxx.sh
+    "-DCXX_SUPPORTS_CXX11=TRUE"
+    "-DCXX_SUPPORTS_CXX_STD=TRUE"
+    "-DLIBUNWIND_USE_COMPILER_RT=TRUE"
+    "-DLIBUNWIND_ENABLE_THREADS=TRUE"
+    "-DLIBUNWIND_ENABLE_CROSS_UNWINDING=FALSE"
+    "-DCMAKE_CXX_FLAGS=-Wno-dll-attribute-on-redeclaration"
+    "-DCMAKE_C_FLAGS=-Wno-dll-attribute-on-redeclaration"
+    "-DCMAKE_SHARED_LINKER_FLAGS=-lpsapi"
+  ] ++ stdenv.lib.optional (!enableShared) "-DLIBUNWIND_ENABLE_SHARED=OFF";
+}
