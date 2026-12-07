From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/67] rocmPackages_10.rocwmma: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:34 +0000
Message-ID: <598757.patch.a5dbd9a40bf2@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/a5dbd9a40bf28ad20ecede23e3809934388de8c9
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130534.Q8i2LK9zrlrLJvWfwso8wmT2jB9mt979tDCvrDpEehg@z>

---
 pkgs/development/rocm-modules/10/default.nix  |  2 +-
 .../rocwmma/0000-dont-fetch-googletest.patch  | 35 ------------
 .../rocm-modules/10/rocwmma/default.nix       | 57 ++++++++++++++-----
 .../10/rocwmma/test-gemm-validate.nix         | 34 +++++++++++
 4 files changed, 78 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch
 create mode 100644 pkgs/development/rocm-modules/10/rocwmma/test-gemm-validate.nix

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 4d74bfa4a899..64419a3ed83e 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -149,7 +149,7 @@ let
 
       #rocsolver = self.callPackage ./rocsolver { };
 
-      #rocwmma = self.callPackage ./rocwmma { };
+      rocwmma = self.callPackage ./rocwmma { };
 
       #rocalution = self.callPackage ./rocalution { };
 
diff --git a/pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch b/pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch
deleted file mode 100644
index fa47a3c42249..000000000000
--- a/pkgs/development/rocm-modules/10/rocwmma/0000-dont-fetch-googletest.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index 0d00883..86ce282 100644
---- a/test/CMakeLists.txt
-+++ b/test/CMakeLists.txt
-@@ -30,30 +30,6 @@ cmake_dependent_option( ROCWMMA_BUILD_VALIDATION_TESTS "Build validation tests"
- cmake_dependent_option( ROCWMMA_BUILD_BENCHMARK_TESTS "Build benchmarking tests" OFF "ROCWMMA_BUILD_TESTS" OFF )
- cmake_dependent_option( ROCWMMA_BUILD_EXTENDED_TESTS "Build extended test parameter coverage" OFF "ROCWMMA_BUILD_TESTS" OFF )
- 
--# Test/benchmark requires additional dependencies
--include( FetchContent )
--
--FetchContent_Declare(
--  googletest
--  GIT_REPOSITORY https://github.com/google/googletest.git
--  GIT_TAG release-1.12.1
--)
--FetchContent_GetProperties(googletest)
--if(NOT googletest_POPULATED)
--
--  # Fetch the content using default details
--  FetchContent_Populate(googletest)
--  # Save the shared libs setting, then force to static libs
--  set(BUILD_SHARED_LIBS_OLD ${BUILD_SHARED_LIBS})
--  set(BUILD_SHARED_LIBS OFF CACHE INTERNAL "Build SHARED libraries" FORCE)
--  
--  # Add gtest targets as static libs
--  add_subdirectory(${googletest_SOURCE_DIR} ${googletest_BINARY_DIR})
--  
--  # Restore shared libs setting
--  set(BUILD_SHARED_LIBS ${BUILD_SHARED_LIBS_OLD} CACHE INTERNAL "Build SHARED libraries" FORCE)
--endif()
--
- set(ROCWMMA_TEST_INCLUDE_DIRS ${CMAKE_CURRENT_SOURCE_DIR})
- set(ROCWMMA_COMMON_TEST_SOURCES ${CMAKE_CURRENT_SOURCE_DIR}/hip_device.cpp
-                                 ${CMAKE_CURRENT_SOURCE_DIR}/rocwmma_gtest_main.cpp)
diff --git a/pkgs/development/rocm-modules/10/rocwmma/default.nix b/pkgs/development/rocm-modules/10/rocwmma/default.nix
index 454cced2a0fd..0882bf913af6 100644
--- a/pkgs/development/rocm-modules/10/rocwmma/default.nix
+++ b/pkgs/development/rocm-modules/10/rocwmma/default.nix
@@ -5,21 +5,24 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
-  rocm-smi,
+  amdsmi,
   clr,
   openmp,
   gtest,
   rocblas,
-  buildTests ? false, # Will likely fail building because wavefront shifts are not supported for certain archs
+  callPackage,
+  buildTests ? false,
   buildExtendedTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
+  # for tests
+  rocwmma,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "rocwmma";
-  version = "7.2.4";
+  pname = "rocwmma${clr.gpuArchSuffix}";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -37,19 +40,15 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocwmma"
       "shared"
     ];
-    hash = "sha256-eoF8a7zknpgvDOSDzolOrdtszUJ5tC7Ur2sRShiQEO0=";
+    hash = "sha256-vN0s7lDUK9lEi3jClGZzouWi9Vej0v/gsTe707m+oE0=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocwmma";
 
-  patches = lib.optionals (buildTests || buildBenchmarks) [
-    ./0000-dont-fetch-googletest.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     rocm-cmake
@@ -60,11 +59,23 @@ stdenv.mkDerivation (finalAttrs: {
     openmp
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
-    rocm-smi
+    amdsmi
     gtest
     rocblas
   ];
 
+  # The gemm test TUs are extremely memory heavy. Limit parallelism to avoid running out of memory
+  preConfigure = lib.optionalString buildExtendedTests ''
+    MEM_GB_TOTAL=$(awk '/MemTotal/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
+    MEM_GB_AVAILABLE=$(awk '/MemAvailable/ { printf "%d \n", $2/1024/1024 }' /proc/meminfo)
+    APPX_GB=$((MEM_GB_AVAILABLE > MEM_GB_TOTAL ? MEM_GB_TOTAL : MEM_GB_AVAILABLE))
+    GB_PER_CORE=6
+    MAX_CORES=$((APPX_GB/GB_PER_CORE))
+    if [ "$MAX_CORES" -lt 1 ]; then MAX_CORES=1; fi
+    export NIX_BUILD_CORES="$((NIX_BUILD_CORES > MAX_CORES ? MAX_CORES : NIX_BUILD_CORES))"
+    echo "Capped NIX_BUILD_CORES to $NIX_BUILD_CORES based on available mem: $APPX_GB GB (using $GB_PER_CORE GB/core)"
+  '';
+
   cmakeFlags = [
     "-DROCWMMA_BUILD_TESTS=${if buildTests || buildBenchmarks then "ON" else "OFF"}"
     "-DROCWMMA_BUILD_SAMPLES=${if buildSamples then "ON" else "OFF"}"
@@ -83,11 +94,16 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals buildBenchmarks [
     "-DROCWMMA_BUILD_BENCHMARK_TESTS=ON"
     "-DROCWMMA_BENCHMARK_WITH_ROCBLAS=ON"
+  ]
+  ++ lib.optionals (buildTests || buildBenchmarks) [
+    "-DROCWMMA_USE_SYSTEM_GOOGLETEST=ON"
   ];
 
   postInstall =
     lib.optionalString (buildTests || buildBenchmarks) ''
       mkdir -p $test/bin
+      mv $out/bin/rocwmma $test/bin
+      mv $out/bin/rocwmma_regression_tests $test/bin
       mv $out/bin/{*_test,*-validate} $test/bin
     ''
     + lib.optionalString buildBenchmarks ''
@@ -96,15 +112,28 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString buildSamples ''
       mkdir -p $sample/bin
-      mv $out/bin/sgemmv $sample/bin
-      mv $out/bin/simple_gemm $sample/bin
-      mv $out/bin/simple_dlrm $sample/bin
+      mv $out/bin/simple_* $sample/bin
+      mv $out/bin/perf_* $sample/bin
     ''
     + lib.optionalString (buildTests || buildBenchmarks || buildSamples) ''
       rm -rf $out/bin
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
+  passthru.tests.rocwmmaTested = rocwmma.override {
+    buildTests = true;
+    buildExtendedTests = false;
+    buildBenchmarks = true;
+    buildSamples = true;
+  };
+  passthru.impureTests = {
+    gemm-validate = callPackage ./test-gemm-validate.nix {
+      rocwmma = rocwmma.override {
+        buildTests = true;
+        buildExtendedTests = true;
+      };
+    };
+  };
 
   meta = {
     description = "Mixed precision matrix multiplication and accumulation";
diff --git a/pkgs/development/rocm-modules/10/rocwmma/test-gemm-validate.nix b/pkgs/development/rocm-modules/10/rocwmma/test-gemm-validate.nix
new file mode 100644
index 000000000000..06da9d20a220
--- /dev/null
+++ b/pkgs/development/rocm-modules/10/rocwmma/test-gemm-validate.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  makeImpureTest,
+  rocm-smi,
+  rocwmma,
+}:
+
+makeImpureTest {
+  name = "gemm-validate";
+  testedPackage = "rocmPackages_10.rocwmma";
+
+  sandboxPaths = [
+    "/sys"
+    "/dev/dri"
+    "/dev/kfd"
+  ];
+
+  nativeBuildInputs = [
+    rocm-smi
+    rocwmma.test
+  ];
+
+  testScript = ''
+    rocm-smi
+
+    # run single test from the suite to check end to end works
+    ${rocwmma.test}/bin/gemm_PGR1_LB2_MP0_MB_CP_BLK-validate \
+      --gtest_filter='Gemm_PGR1_LB2_MP0_MB_CP/BLK_16x16_NN_1x1.RunKernel/0'
+  '';
+
+  meta = {
+    teams = [ lib.teams.rocm ];
+  };
+}
