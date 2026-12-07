From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/67] rocmPackages_10: remove extra string interpolations, use cmakeBool
Date: Mon, 07 Dec 2026 13:05:48 +0000
Message-ID: <598757.patch.3ae6b4a55f48@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/3ae6b4a55f487498229cc1c8a397e0bf8c283165
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130548.QqJpcwpBf1WbMpqSgyWFqofhheV2Yx6W4294da-I6XA@z>

Notes:
- limited changes to flags already being updated, this is not a full
  modernizing cmake flags change.
---
 .../rocm-modules/10/aotriton/default.nix       |  2 +-
 .../rocm-modules/10/composable_kernel/base.nix | 18 +++++++++---------
 .../rocm-modules/10/hipblaslt/default.nix      |  2 +-
 .../rocm-modules/10/hipfile/default.nix        |  2 +-
 .../rocm-modules/10/hipsolver/default.nix      | 12 ++++++------
 .../rocm-modules/10/hipsparselt/default.nix    |  2 +-
 .../rocm-modules/10/miopen/default.nix         |  8 +++-----
 .../rocm-modules/10/rocmlir/default.nix        |  2 +-
 .../rocm-modules/10/rocshmem/default.nix       |  2 +-
 .../rocm-modules/10/tensile/default.nix        |  2 +-
 10 files changed, 25 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/aotriton/default.nix b/pkgs/development/rocm-modules/10/aotriton/default.nix
index 9576d8d2cbfa..9b5c5cb23186 100644
--- a/pkgs/development/rocm-modules/10/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/10/aotriton/default.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     AOTRITON_CI_SUPPLIED_SHA1 = finalAttrs.version;
-    ROCM_PATH = "${clr}";
+    ROCM_PATH = clr.outPath;
     CFLAGS = "-w -g1 -gz -Wno-c++11-narrowing";
     CXXFLAGS = finalAttrs.env.CFLAGS;
     TRITON_STORE_BINARY_ONLY = 1; # reduce triton disk space usage
diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
index d5ac32e5185a..4655df123496 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
@@ -111,11 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
-    (lib.cmakeFeature "BUILD_DEV" "OFF")
-    (lib.cmakeFeature "BUILD_MHA_LIB" "ON")
-    (lib.cmakeFeature "ROCM_PATH" "${clr}")
-    (lib.cmakeFeature "ENABLE_CLANG_CPP_CHECKS" "OFF")
-    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" "${clr}")
+    (lib.cmakeBool "BUILD_DEV" false)
+    (lib.cmakeBool "BUILD_MHA_LIB" true)
+    (lib.cmakeFeature "ROCM_PATH" clr.outPath)
+    (lib.cmakeBool "ENABLE_CLANG_CPP_CHECKS" false)
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" clr.outPath)
 
     # FP8 can build for 908/90a but very slow build
     # and produces unusably slow kernels that are huge
@@ -132,12 +132,12 @@ stdenv.mkDerivation (finalAttrs: {
     # per readme this is required if archs are dissimilar
     # In rocm-6.3.x not setting any arch flag worked
     # but setting dissimilar arches always failed
-    (lib.cmakeFeature "GPU_ARCHS" "${lib.concatStringsSep ";" gpuTargets}")
+    (lib.cmakeFeature "GPU_ARCHS" (lib.concatStringsSep ";" gpuTargets))
   ]
   ++ lib.optionals (buildTests || buildExamples) [
     # Flags required for tests to build
-    (lib.cmakeFeature "GPU_TARGETS" "${lib.concatStringsSep ";" gpuTargets}")
-    (lib.cmakeFeature "MIOPEN_REQ_LIBS_ONLY" "OFF")
+    (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" gpuTargets))
+    (lib.cmakeBool "MIOPEN_REQ_LIBS_ONLY" false)
 
     # make sure not to build the expensive target
     (lib.cmakeBool "BUILD_MHA_LIB" false)
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_CK_TILE_ENGINE_TESTS" true)
   ]
   ++ lib.optionals buildTests [
-    (lib.cmakeFeature "BUILD_TESTING" "ON")
+    (lib.cmakeBool "BUILD_TESTING" true)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GTEST" "googletest-src")
   ];
 
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/default.nix b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
index 38b5817e9879..799cde12f10d 100644
--- a/pkgs/development/rocm-modules/10/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.CXX = compiler;
   env.CFLAGS = cFlags;
   env.CXXFLAGS = cFlags;
-  env.ROCM_PATH = "${clr}";
+  env.ROCM_PATH = clr.outPath;
   env.TENSILE_ROCM_ASSEMBLER_PATH = lib.getExe' clr "amdclang++";
   env.TENSILE_GEN_ASSEMBLY_TOOLCHAIN = lib.getExe' clr "amdclang++";
   env.LD_PRELOAD = "${jemalloc}/lib/libjemalloc.so";
diff --git a/pkgs/development/rocm-modules/10/hipfile/default.nix b/pkgs/development/rocm-modules/10/hipfile/default.nix
index e238759a181e..c6303e58a573 100644
--- a/pkgs/development/rocm-modules/10/hipfile/default.nix
+++ b/pkgs/development/rocm-modules/10/hipfile/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.CXXFLAGS = "-I${util-linuxMinimal.dev}/include";
   cmakeFlags = [
-    (lib.cmakeFeature "ROCM_PATH" "${clr}")
+    (lib.cmakeFeature "ROCM_PATH" clr.outPath)
   ];
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
diff --git a/pkgs/development/rocm-modules/10/hipsolver/default.nix b/pkgs/development/rocm-modules/10/hipsolver/default.nix
index 4c2e40668a11..05a883a51679 100644
--- a/pkgs/development/rocm-modules/10/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsolver/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = lib.optionalAttrs buildTests {
     # fix missing includes in tests
-    ROCM_PATH = "${clr}";
+    ROCM_PATH = clr.outPath;
     CFLAGS = "-isystem ${clr}/include";
     CXXFLAGS = "-isystem ${clr}/include";
   };
@@ -88,17 +88,17 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     # use system lapack
-    (lib.cmakeFeature "HIPSOLVER_INTERNAL_LAPACK_BUILD" "OFF")
-    (lib.cmakeFeature "HIPSOLVER_FIND_PACKAGE_LAPACK_CONFIG" "OFF")
+    (lib.cmakeBool "HIPSOLVER_INTERNAL_LAPACK_BUILD" false)
+    (lib.cmakeBool "HIPSOLVER_FIND_PACKAGE_LAPACK_CONFIG" false)
   ]
   ++ lib.optionals buildTests [
-    (lib.cmakeFeature "BUILD_CLIENTS_TESTS" "ON")
+    (lib.cmakeBool "BUILD_CLIENTS_TESTS" true)
   ]
   ++ lib.optionals buildBenchmarks [
-    (lib.cmakeFeature "BUILD_CLIENTS_BENCHMARKS" "ON")
+    (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" true)
   ]
   ++ lib.optionals buildSamples [
-    (lib.cmakeFeature "BUILD_CLIENTS_SAMPLES" "ON")
+    (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" true)
   ];
 
   postInstall =
diff --git a/pkgs/development/rocm-modules/10/hipsparselt/default.nix b/pkgs/development/rocm-modules/10/hipsparselt/default.nix
index 2480d9ce39b8..9c1ac851d204 100644
--- a/pkgs/development/rocm-modules/10/hipsparselt/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsparselt/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   env.CXX = compiler;
-  env.ROCM_PATH = "${clr}";
+  env.ROCM_PATH = clr.outPath;
   env.TENSILE_ROCM_ASSEMBLER_PATH = lib.getExe' clr "amdclang++";
   env.TENSILE_GEN_ASSEMBLY_TOOLCHAIN = lib.getExe' clr "amdclang++";
   requiredSystemFeatures = [ "big-parallel" ];
diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
index 3dc7e06c8b58..ca6454a4a1ed 100644
--- a/pkgs/development/rocm-modules/10/miopen/default.nix
+++ b/pkgs/development/rocm-modules/10/miopen/default.nix
@@ -204,8 +204,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    (lib.cmakeFeature "GPU_TARGETS" "${lib.concatStringsSep ";" supportedTargets}")
-    (lib.cmakeFeature "GPU_ARCHS" "${lib.concatStringsSep ";" supportedTargets}")
+    (lib.cmakeFeature "GPU_TARGETS" (lib.concatStringsSep ";" supportedTargets))
+    (lib.cmakeFeature "GPU_ARCHS" (lib.concatStringsSep ";" supportedTargets))
     (lib.cmakeFeature "CMAKE_VERBOSE_MAKEFILE" "ON")
     (lib.cmakeFeature "CMAKE_MODULE_PATH" "${clr}/hip/cmake")
 
@@ -214,14 +214,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.cmakeFeature "CMAKE_C_COMPILER" "amdclang")
     (lib.cmakeFeature "CMAKE_CXX_COMPILER" "amdclang++")
-    (lib.cmakeFeature "ROCM_PATH" "${clr}")
-    (lib.cmakeFeature "HIP_ROOT_DIR" "${clr}")
+    (lib.cmakeFeature "ROCM_PATH" clr.outPath)
     (lib.cmakeBool "MIOPEN_USE_ROCBLAS" true)
     (lib.cmakeBool "MIOPEN_USE_HIPBLASLT" true)
     (lib.cmakeBool "MIOPEN_USE_COMPOSABLEKERNEL" withComposableKernel)
     (lib.cmakeBool "MIOPEN_USE_HIPRTC" true)
     (lib.cmakeBool "MIOPEN_USE_COMGR" true)
-    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" "${clr}")
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
diff --git a/pkgs/development/rocm-modules/10/rocmlir/default.nix b/pkgs/development/rocm-modules/10/rocmlir/default.nix
index cc3218a79848..e1d333e8bbc2 100644
--- a/pkgs/development/rocm-modules/10/rocmlir/default.nix
+++ b/pkgs/development/rocm-modules/10/rocmlir/default.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "LLVM_ENABLE_ZLIB" "FORCE_ON")
     (lib.cmakeBool "LLVM_ENABLE_LIBCXX" true)
     (lib.cmakeBool "LLVM_ENABLE_TERMINFO" true)
-    (lib.cmakeFeature "ROCM_PATH" "${clr}")
+    (lib.cmakeFeature "ROCM_PATH" clr.outPath)
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
diff --git a/pkgs/development/rocm-modules/10/rocshmem/default.nix b/pkgs/development/rocm-modules/10/rocshmem/default.nix
index fbe51b12a7a6..b37826d6ee7d 100644
--- a/pkgs/development/rocm-modules/10/rocshmem/default.nix
+++ b/pkgs/development/rocm-modules/10/rocshmem/default.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CMAKE_POSITION_INDEPENDENT_CODE" true)
     (lib.cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
     (lib.cmakeFeature "ROCM_VERSION" rocm-core.ROCM_LIBPATCH_VERSION)
-    (lib.cmakeFeature "ROCM_PATH" "${rocm-path}")
+    (lib.cmakeFeature "ROCM_PATH" rocm-path.outPath)
     (lib.cmakeBool "USE_IPC" true)
     (lib.cmakeBool "USE_RO" useReverseOffload)
     (lib.cmakeBool "USE_SINGLE_NODE" (!useMpi))
diff --git a/pkgs/development/rocm-modules/10/tensile/default.nix b/pkgs/development/rocm-modules/10/tensile/default.nix
index 99e8e2d33342..915d1ea8f601 100644
--- a/pkgs/development/rocm-modules/10/tensile/default.nix
+++ b/pkgs/development/rocm-modules/10/tensile/default.nix
@@ -79,7 +79,7 @@ buildPythonPackage (finalAttrs: {
 
   env = {
     dontCheckPythonMetadata = true;
-    ROCM_PATH = "${clr}";
+    ROCM_PATH = clr.outPath;
   };
 
   pythonImportsCheck = [ "Tensile" ];
