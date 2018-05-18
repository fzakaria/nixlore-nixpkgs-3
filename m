From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] llvm6: refactor cross flag generation, prep for use elsewhere
Date: Fri, 18 May 2018 01:19:11 +0000
Message-ID: <40711.patch.0838e702392d@nixpkgs.nixlore.dev>
In-Reply-To: <40711@nixpkgs.nixlore.dev>
References: <40711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40711/commits/0838e702392d45703cf7b06f923356a119638370
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/6/default.nix |  7 ++-
 pkgs/development/compilers/llvm/6/llvm.nix    | 32 +++-----------
 .../compilers/llvm/cross-flags.nix            | 44 +++++++++++++++++++
 3 files changed, 55 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/cross-flags.nix

diff --git a/pkgs/development/compilers/llvm/6/default.nix b/pkgs/development/compilers/llvm/6/default.nix
index cfa9e9e15fcf..c21594c13004 100644
--- a/pkgs/development/compilers/llvm/6/default.nix
+++ b/pkgs/development/compilers/llvm/6/default.nix
@@ -1,10 +1,11 @@
 { lowPrio, newScope, stdenv, targetPlatform, cmake, libstdcxxHook
 , libxml2, python2, isl, fetchurl, overrideCC, wrapCC, ccWrapperFun
 , darwin
+, buildPackages
 }:
 
 let
-  callPackage = newScope (self // { inherit stdenv cmake libxml2 python2 isl release_version version fetch; });
+  callPackage = newScope (self // { inherit stdenv cmake libxml2 python2 isl release_version version fetch crossFlags; });
 
   release_version = "6.0.0";
   version = release_version; # differentiating these is important for rc's
@@ -13,6 +14,10 @@ let
     url = "http://releases.llvm.org/${release_version}/${name}-${version}.src.tar.xz";
     inherit sha256;
   };
+  crossFlags = import ../cross-flags.nix {
+    inherit (stdenv) lib;
+    buildCC = buildPackages.stdenv.cc;
+  };
 
   compiler-rt_src = fetch "compiler-rt" "16m7rvh3w6vq10iwkjrr1nn293djld3xm62l5zasisaprx117k6h";
   clang-tools-extra_src = fetch "clang-tools-extra" "1ll9v6r29xfdiywbn9iss49ad39ah3fk91wiv0sr6k6k9i544fq5";
diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
index cabef05565f6..1cc00aea59fd 100644
--- a/pkgs/development/compilers/llvm/6/llvm.nix
+++ b/pkgs/development/compilers/llvm/6/llvm.nix
@@ -18,7 +18,7 @@
 , enableSharedLibraries ? true
 , enableWasm ? true
 , darwin
-, buildPackages
+, crossFlags
 }:
 
 let
@@ -27,6 +27,7 @@ let
   # Used when creating a version-suffixed symlink of libLLVM.dylib
   shortVersion = with stdenv.lib;
     concatStringsSep "." (take 2 (splitString "." release_version));
+
 in stdenv.mkDerivation (rec {
   name = "llvm-${version}";
 
@@ -38,30 +39,6 @@ in stdenv.mkDerivation (rec {
     mv compiler-rt-* $sourceRoot/projects/compiler-rt
   '';
 
-  # When cross-compiling we provide a second set of cmake flags for "native",
-  # the following handles this and generates string suitable for passing in.
-  crossNativeFlags = let
-    getPrefixed = pkg: prefix: name: "${stdenv.lib.getBin pkg}/bin/${prefix}${name}";
-    getBuildCCBin = getPrefixed buildPackages.stdenv.cc stdenv.cc.nativePrefix;
-    getBuildBin = getPrefixed buildPackages.stdenv.cc.bintools.bintools stdenv.cc.nativePrefix;
-    genCMakeFlag = n: v: "-D${n}=${v}";
-    nativeFlags = stdenv.lib.mapAttrsToList genCMakeFlag {
-      # Toolchain
-      CMAKE_C_COMPILER = getBuildCCBin "cc";
-      CMAKE_CXX_COMPILER = getBuildCCBin "c++";
-      CMAKE_AR = getBuildBin "ar";
-      CMAKE_RANLIB = getBuildBin "ranlib";
-      CMAKE_STRIP = getBuildBin "strip";
-
-      # Disable LLVM bits that are unneeded or cause breakage
-      COMPILER_RT_INCLUDE_TESTS = "OFF";
-      LLVM_INCLUDE_TESTS = "OFF";
-      LLVM_BUILD_RUNTIME = "OFF";
-      # Don't try to build compiler-rt in the native variant
-      LLVM_BUILD_EXTERNAL_COMPILER_RT = "ON";
-    };
-  in stdenv.lib.concatStringsSep ";" nativeFlags;
-
   outputs = [ "out" "python" ]
     ++ stdenv.lib.optional enableSharedLibraries "lib";
 
@@ -143,8 +120,9 @@ in stdenv.mkDerivation (rec {
   ++ stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
     "-DCMAKE_CROSSCOMPILING=ON" # inferred when setting CMAKE_SYSTEM_NAME, but is satisfying to do so explicitly
     "-DCMAKE_SYSTEM_NAME=Linux" # FIXME: set this appropriately so isn't limited to linux
-    # Specify set of cmake flags to use for "NATIVE", generated earlier.
-    "-DCROSS_TOOLCHAIN_FLAGS_NATIVE=${crossNativeFlags}"
+
+    # Pass in the set of flags used for "native" configuration
+    "-DCROSS_TOOLCHAIN_FLAGS_NATIVE=${crossFlags}"
   ] ++ stdenv.lib.optional enableWasm
    "-DLLVM_EXPERIMENTAL_TARGETS_TO_BUILD=WebAssembly"
   ;
diff --git a/pkgs/development/compilers/llvm/cross-flags.nix b/pkgs/development/compilers/llvm/cross-flags.nix
new file mode 100644
index 000000000000..99faa642488a
--- /dev/null
+++ b/pkgs/development/compilers/llvm/cross-flags.nix
@@ -0,0 +1,44 @@
+# When cross-compiling we provide a second set of cmake flags for "native" (to the builder) configuration.
+
+# This file is mostly concerned with:
+# * specifying "toolchain" details for build-native use, via conventional cmake variables like CMAKE_C_COMPILER
+# * generating a single string that contains these flags and any other options needed
+
+{ lib, buildCC }:
+
+lib.makeOverridable (
+
+{
+  extraFlagAttrs ? {},
+}:
+
+let
+  getPrefixed = pkg: prefix: name: "${lib.getBin pkg}/bin/${prefix}${name}";
+
+  getBuildCCBin = getPrefixed buildCC buildCC.targetPrefix;
+  getBuildBin = getPrefixed buildCC.bintools.bintools buildCC.targetPrefix;
+  genCMakeFlag = n: v: "-D${n}=${v}";
+
+  toolchainFlagAttrs = {
+    # Toolchain
+    CMAKE_C_COMPILER = getBuildCCBin "cc";
+    CMAKE_CXX_COMPILER = getBuildCCBin "c++";
+    CMAKE_AR = getBuildBin "ar";
+    CMAKE_RANLIB = getBuildBin "ranlib";
+    CMAKE_STRIP = getBuildBin "strip";
+  };
+  commonFlagAttrs = {
+    # Disable LLVM bits that are unneeded or cause breakage
+    COMPILER_RT_INCLUDE_TESTS = "OFF";
+    LLVM_INCLUDE_TESTS = "OFF";
+    LLVM_BUILD_RUNTIME = "OFF";
+    # Don't try to build compiler-rt in the native variant
+    LLVM_BUILD_EXTERNAL_COMPILER_RT = "ON";
+  };
+  nativeFlagAttrs = toolchainFlagAttrs // commonFlagAttrs // extraFlagAttrs;
+  nativeFlags = lib.mapAttrsToList genCMakeFlag nativeFlagAttrs;
+
+  nativeFlagStr = lib.concatStringsSep ";" nativeFlags;
+in
+  nativeFlagStr
+) {}
