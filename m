From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/67] rocmPackages_10: correct comments, fix formatting
Date: Mon, 07 Dec 2026 13:05:45 +0000
Message-ID: <598757.patch.7f0ca228b018@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/7f0ca228b01802cdb592d92bb5f0a4ef9bcbdf19
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130545.vHMq6RvGb94lHsclmaGAYRbM0tWuUI4nsQ2KPIViDag@z>

---
 pkgs/by-name/li/libdivide/package.nix         |   4 +-
 .../10/composable_kernel/base.nix             |   9 +-
 pkgs/development/rocm-modules/10/default.nix  |   5 +-
 .../rocm-modules/10/hipblaslt/default.nix     |   5 +-
 .../rocm-modules/10/hipcub/default.nix        |   7 +-
 .../rocm-modules/10/hipfft/default.nix        |   6 +-
 .../rocm-modules/10/hiprand/default.nix       |   4 +-
 .../rocm-modules/10/hipsolver/default.nix     |   6 +-
 .../rocm-modules/10/hipsparse/default.nix     |   8 +-
 .../rocm-modules/10/hipsparselt/default.nix   |  13 +-
 .../rocm-modules/10/llvm/default.nix          |  43 ++++---
 .../rocm-modules/10/migraphx/default.nix      |   5 +-
 .../rocm-modules/10/miopen/default.nix        |   4 +-
 .../rocm-modules/10/rdc/default.nix           |   4 +-
 .../rocm-modules/10/rocblas/default.nix       |   7 +-
 .../rocm-modules/10/rocm-core/default.nix     |   7 +-
 .../rocm-modules/10/rocprim/default.nix       |  25 ++--
 .../rocm-modules/10/rocrand/default.nix       |   5 +-
 .../rocm-modules/10/rocshmem/default.nix      |   1 -
 .../rocm-modules/10/rocsolver/default.nix     |   7 +-
 .../rocm-modules/10/rocsparse/default.nix     |   5 +-
 .../rocm-modules/10/rocthrust/default.nix     |  21 +--
 .../rocm-modules/10/roctracer/default.nix     |   3 +-
 pkgs/development/rocm-modules/10/update.nix   | 120 +++++++++---------
 24 files changed, 185 insertions(+), 139 deletions(-)

diff --git a/pkgs/by-name/li/libdivide/package.nix b/pkgs/by-name/li/libdivide/package.nix
index 7c567cf9e405..7f5e0da520b8 100644
--- a/pkgs/by-name/li/libdivide/package.nix
+++ b/pkgs/by-name/li/libdivide/package.nix
@@ -9,6 +9,9 @@ clangStdenv.mkDerivation rec {
   pname = "libdivide";
   version = "5.4.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = pkgs.fetchFromGitHub {
     owner = "ridiculousfish";
     repo = "libdivide";
@@ -29,4 +32,3 @@ clangStdenv.mkDerivation rec {
     maintainers = [ ];
   };
 }
-
diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
index a8416c79a1b8..d5ac32e5185a 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
@@ -41,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     exit 1
   '';
 
+  # copy so build doesn't fail on unwritable gtest directory
   preConfigure = lib.optionalString buildTests ''
-    # copy so build doesn't fail on unwritable gtest directory
     cp -r ${gtest.src} test/googletest-src
   '';
 
@@ -201,10 +201,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     updateScript = rocmUpdateScript { inherit finalAttrs; };
     #https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/composablekernel/profiler/src/CMakeLists.txt#L265C35-L265C48
-    anySupportedGfxTarget = lib.lists.any (s:
-      lib.strings.hasPrefix "gfx9" s ||
-      lib.strings.hasPrefix "gfx11" s ||
-      lib.strings.hasPrefix "gfx12" s
+    anySupportedGfxTarget = lib.lists.any (
+      s:
+      lib.strings.hasPrefix "gfx9" s || lib.strings.hasPrefix "gfx11" s || lib.strings.hasPrefix "gfx12" s
     ) gpuTargets;
     anyMfmaTarget =
       (lib.lists.intersectLists gpuTargets [
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 1eaacb4c082f..6c397a0a0f3d 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -181,7 +181,7 @@ let
       miopen = self.callPackage ./miopen {
         # boost > 1.90 may error: https://github.com/ROCm/rocm-libraries/issues/9620
         boost = boost179.override { enableStatic = true; };
-        frugally-deep = pkgs.frugally-deep.overrideAttrs(old: rec {
+        frugally-deep = pkgs.frugally-deep.overrideAttrs (old: rec {
           version = "0.15.31";
           src = pkgs.fetchFromGitHub {
             owner = "Dobiasd";
@@ -198,7 +198,7 @@ let
 
       rpp = self.callPackage ./rpp { };
 
-      rpp-hip = self.rpp.override{ useCPU = false; };
+      rpp-hip = self.rpp.override { useCPU = false; };
 
       rpp-cpu = self.rpp.override { useCPU = true; };
 
@@ -370,4 +370,3 @@ outer
     "gfx1201"
   ];
 }
-
diff --git a/pkgs/development/rocm-modules/10/hipblaslt/default.nix b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
index bab8165a92e0..38b5817e9879 100644
--- a/pkgs/development/rocm-modules/10/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/10/hipblaslt/default.nix
@@ -306,7 +306,10 @@ stdenv.mkDerivation (finalAttrs: {
   # so we have to support building an empty hipblaslt
   passthru.supportsTargetArches = supportsTargetArches;
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.hipblasltTested = hipblaslt.override{ buildTests = true; buildSamples = true; };
+  passthru.tests.hipblasltTested = hipblaslt.override {
+    buildTests = true;
+    buildSamples = true;
+  };
   meta = {
     description = "Library that provides general matrix-matrix operations with a flexible API";
     homepage = "https://github.com/ROCm/rocm-libraries/tree/develop/projects/hipblaslt";
diff --git a/pkgs/development/rocm-modules/10/hipcub/default.nix b/pkgs/development/rocm-modules/10/hipcub/default.nix
index 205d0196a2f1..02df8c67dd34 100644
--- a/pkgs/development/rocm-modules/10/hipcub/default.nix
+++ b/pkgs/development/rocm-modules/10/hipcub/default.nix
@@ -13,7 +13,7 @@
   buildBenchmarks ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
   # for tests
-  hipcub
+  hipcub,
 }:
 
 # CUB can also be used as a backend instead of rocPRIM.
@@ -92,7 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.hipcubTested = hipcub.override{ buildTests = true; buildBenchmarks = true; };
+  passthru.tests.hipcubTested = hipcub.override {
+    buildTests = true;
+    buildBenchmarks = true;
+  };
 
   meta = {
     description = "Thin wrapper library on top of rocPRIM or CUB";
diff --git a/pkgs/development/rocm-modules/10/hipfft/default.nix b/pkgs/development/rocm-modules/10/hipfft/default.nix
index b3912b8456a1..275f576c04aa 100644
--- a/pkgs/development/rocm-modules/10/hipfft/default.nix
+++ b/pkgs/development/rocm-modules/10/hipfft/default.nix
@@ -119,7 +119,11 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.hipfftTested = hipfft.override{ buildTests = true; buildBenchmarks = true; buildSamples = true; };
+  passthru.tests.hipfftTested = hipfft.override {
+    buildTests = true;
+    buildBenchmarks = true;
+    buildSamples = true;
+  };
 
   meta = {
     description = "FFT marshalling library";
diff --git a/pkgs/development/rocm-modules/10/hiprand/default.nix b/pkgs/development/rocm-modules/10/hiprand/default.nix
index 47ae5a2dfafa..8772e736291d 100644
--- a/pkgs/development/rocm-modules/10/hiprand/default.nix
+++ b/pkgs/development/rocm-modules/10/hiprand/default.nix
@@ -11,7 +11,7 @@
   buildTests ? false,
   gpuTargets ? clr.localGpuTargets or [ ],
   # for test
-  hiprand
+  hiprand,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.hiprandTested = hiprand.override{ buildTests = true; };
+  passthru.tests.hiprandTested = hiprand.override { buildTests = true; };
 
   meta = {
     description = "HIP wrapper for rocRAND and cuRAND";
diff --git a/pkgs/development/rocm-modules/10/hipsolver/default.nix b/pkgs/development/rocm-modules/10/hipsolver/default.nix
index f4e2bf10480c..4c2e40668a11 100644
--- a/pkgs/development/rocm-modules/10/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsolver/default.nix
@@ -121,7 +121,11 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.hipsolverTested = hipsolver.override{ buildTests = true; buildBenchmarks = true; buildSamples = true; };
+  passthru.tests.hipsolverTested = hipsolver.override {
+    buildTests = true;
+    buildBenchmarks = true;
+    buildSamples = true;
+  };
 
   meta = {
     description = "ROCm SOLVER marshalling library";
diff --git a/pkgs/development/rocm-modules/10/hipsparse/default.nix b/pkgs/development/rocm-modules/10/hipsparse/default.nix
index 671d606069aa..d2f1ebb68dd3 100644
--- a/pkgs/development/rocm-modules/10/hipsparse/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsparse/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
   ]
   ++ lib.optionals buildTests [
-     "-DCMAKE_MATRICES_DIR=matrices"
+    "-DCMAKE_MATRICES_DIR=matrices"
   ];
 
   # We have to manually generate the matrices
@@ -153,7 +153,11 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.hipsparseTested = hipsparse.override{ buildTests = true; buildBenchmarks = true; buildSamples = true; };
+  passthru.tests.hipsparseTested = hipsparse.override {
+    buildTests = true;
+    buildBenchmarks = true;
+    buildSamples = true;
+  };
 
   meta = {
     description = "ROCm SPARSE marshalling library";
diff --git a/pkgs/development/rocm-modules/10/hipsparselt/default.nix b/pkgs/development/rocm-modules/10/hipsparselt/default.nix
index ed43d255b2d1..2480d9ce39b8 100644
--- a/pkgs/development/rocm-modules/10/hipsparselt/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsparselt/default.nix
@@ -27,12 +27,13 @@
 let
   # https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/hipsparselt/cmake/hipsparselt_supported_architectures.cmake#L10-L21
   librarySupportedTargets = [
-      "gfx942"
-      "gfx950"
-      "gfx1250" # not in 10.0 compatibility matrix, only in library
-    ];
-  supportedTargets =
-    lib.lists.filter (x: gpuTargets == [ ] || lib.elem x gpuTargets) librarySupportedTargets;
+    "gfx942"
+    "gfx950"
+    "gfx1250" # not in 10.0 compatibility matrix, only in library
+  ];
+  supportedTargets = lib.lists.filter (
+    x: gpuTargets == [ ] || lib.elem x gpuTargets
+  ) librarySupportedTargets;
   supportsTargetArches = supportedTargets != [ ];
   py = python3.withPackages (ps: [
     ps.pyyaml
diff --git a/pkgs/development/rocm-modules/10/llvm/default.nix b/pkgs/development/rocm-modules/10/llvm/default.nix
index 82246842dd3b..272d60cd4c3e 100644
--- a/pkgs/development/rocm-modules/10/llvm/default.nix
+++ b/pkgs/development/rocm-modules/10/llvm/default.nix
@@ -292,14 +292,15 @@ let
 in
 overrideLlvmPackagesRocm (s: {
   libllvm = (s.prev.libllvm.override { }).overrideAttrs (old: {
-    patches = [ ]
-    ++ old.patches
-    ++ [
-      ./perf-increase-namestring-size.patch
-      # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
-      # it was reverted as it's a pessimization for non-GPU archs, but this compiler
-      # is used mostly for amdgpu
-    ];
+    patches =
+      [ ]
+      ++ old.patches
+      ++ [
+        ./perf-increase-namestring-size.patch
+        # TODO: consider reapplying "Don't include aliases in RegisterClassInfo::IgnoreCSRForAllocOrder"
+        # it was reverted as it's a pessimization for non-GPU archs, but this compiler
+        # is used mostly for amdgpu
+      ];
     dontStrip = profilableStdenv;
     hardeningDisable = [ "all" ];
     nativeBuildInputs = old.nativeBuildInputs ++ [ removeReferencesTo ];
@@ -357,17 +358,18 @@ overrideLlvmPackagesRocm (s: {
         passthru = old.passthru // {
           inherit gcc-prefix;
         };
-        patches = [ ]
-        ++ old.patches
-        ++ [
-          # Never add FHS include paths
-          ./clang-bodge-ignore-systemwide-incls.diff
-          # Prevents builds timing out if a single compiler invocation is very slow but
-          # per-arch jobs are completing by ensuring there's terminal output
-          ./clang-log-jobs.diff
-          ./opt-offload-compress-on-by-default.patch
-          ./perf-shorten-gcclib-include-paths.patch
-        ];
+        patches =
+          [ ]
+          ++ old.patches
+          ++ [
+            # Never add FHS include paths
+            ./clang-bodge-ignore-systemwide-incls.diff
+            # Prevents builds timing out if a single compiler invocation is very slow but
+            # per-arch jobs are completing by ensuring there's terminal output
+            ./clang-log-jobs.diff
+            ./opt-offload-compress-on-by-default.patch
+            ./perf-shorten-gcclib-include-paths.patch
+          ];
         # ROCm 7.2 commits 4dda51261a6 "Replace hostexec with upstream rpc"
         # and 2ca1509d6d2 "Put the RTL, Back!", added CGEmitEmissaryExec.cpp which
         # includes ../../openmp/device/include/EmissaryIds.h, breaking
@@ -453,8 +455,7 @@ overrideLlvmPackagesRocm (s: {
       isGNU = false;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
-    patches = [ ]
-    ++ old.patches;
+    patches = [ ] ++ old.patches;
     meta = old.meta // llvmMeta;
   });
   compiler-rt = s.final.compiler-rt-libc;
diff --git a/pkgs/development/rocm-modules/10/migraphx/default.nix b/pkgs/development/rocm-modules/10/migraphx/default.nix
index 5ab0363e1f48..23724b231169 100644
--- a/pkgs/development/rocm-modules/10/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/10/migraphx/default.nix
@@ -208,7 +208,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.migraphxTested = migraphx.override{ buildTests = true; buildDocs = false; };
+  passthru.tests.migraphxTested = migraphx.override {
+    buildTests = true;
+    buildDocs = false;
+  };
 
   meta = {
     description = "AMD's graph optimization engine";
diff --git a/pkgs/development/rocm-modules/10/miopen/default.nix b/pkgs/development/rocm-modules/10/miopen/default.nix
index db13942aa694..3dc7e06c8b58 100644
--- a/pkgs/development/rocm-modules/10/miopen/default.nix
+++ b/pkgs/development/rocm-modules/10/miopen/default.nix
@@ -324,12 +324,12 @@ stdenv.mkDerivation (finalAttrs: {
     # expensive Instinct GPUs
     # If MIOpen stops embedding .tn.model files the test will also fail, and can be deleted,
     # likely along with the frugally-deep dependency
-    # TODO: fails
+    # https://github.com/ROCm/TheRock/pull/10010 upstream bumps this dep for 10.3
     can-load-models = callPackage ./test-frugally-deep-model-loading.nix {
       inherit (finalAttrs) src version;
       inherit frugally-deep nlohmann_json;
     };
-    miopenTested = miopen.override{ buildTests = true; };
+    miopenTested = miopen.override { buildTests = true; };
   };
   passthru.updateScript = ./update.sh;
   passthru.supportedTargets = supportedTargets;
diff --git a/pkgs/development/rocm-modules/10/rdc/default.nix b/pkgs/development/rocm-modules/10/rdc/default.nix
index 7079e90e1eea..1b2a416ff430 100644
--- a/pkgs/development/rocm-modules/10/rdc/default.nix
+++ b/pkgs/development/rocm-modules/10/rdc/default.nix
@@ -20,7 +20,7 @@
   buildDocs ? true,
   buildTests ? false,
   # for tests
-  rdc
+  rdc,
 }:
 
 let
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.rdcTested = rdc.override{ buildTests = true; };
+  passthru.tests.rdcTested = rdc.override { buildTests = true; };
 
   meta = {
     description = "Simplifies administration and addresses infrastructure challenges in cluster and datacenter environments";
diff --git a/pkgs/development/rocm-modules/10/rocblas/default.nix b/pkgs/development/rocm-modules/10/rocblas/default.nix
index b85a562f3b52..16bd1c49f758 100644
--- a/pkgs/development/rocm-modules/10/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/10/rocblas/default.nix
@@ -33,7 +33,7 @@
   withHipBlasLt ? true,
   gpuTargets ? (clr.localGpuTargets or clr.gpuTargets),
   # for tests
-  rocblas
+  rocblas,
 }:
 
 let
@@ -186,7 +186,10 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     amdgpu_targets = gpuTargets';
     updateScript = rocmUpdateScript { inherit finalAttrs; };
-    tests.roblasTested = rocblas.override{ buildTests = true; buildBenchmarks = true; };
+    tests.roblasTested = rocblas.override {
+      buildTests = true;
+      buildBenchmarks = true;
+    };
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/rocm-modules/10/rocm-core/default.nix b/pkgs/development/rocm-modules/10/rocm-core/default.nix
index eeafa0646bda..5b5240a2acaa 100644
--- a/pkgs/development/rocm-modules/10/rocm-core/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-core/default.nix
@@ -14,11 +14,12 @@
 # only the last usage makes sense in nixpkgs
 let
   padVersion = version: lib.versions.pad 3 version;
-  buildVersion = version:
+  buildVersion =
+    version:
     let
       padIfSingle = s: if lib.stringLength s == 1 then "0${s}" else s;
     in
-      "${lib.versions.major version}${padIfSingle (lib.versions.minor version)}${padIfSingle (lib.versions.patch version)}";
+    "${lib.versions.major version}${padIfSingle (lib.versions.minor version)}${padIfSingle (lib.versions.patch version)}";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-core";
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   env = {
-    ROCM_VERSION="${padVersion finalAttrs.version}";
+    ROCM_VERSION = "${padVersion finalAttrs.version}";
     ROCM_LIBPATCH_VERSION = buildVersion (finalAttrs.env.ROCM_VERSION);
     BUILD_ID = "nixpkgs-${finalAttrs.env.ROCM_LIBPATCH_VERSION}";
     ROCM_BUILD_ID = "${finalAttrs.env.BUILD_ID}";
diff --git a/pkgs/development/rocm-modules/10/rocprim/default.nix b/pkgs/development/rocm-modules/10/rocprim/default.nix
index b72250330441..7843042c609f 100644
--- a/pkgs/development/rocm-modules/10/rocprim/default.nix
+++ b/pkgs/development/rocm-modules/10/rocprim/default.nix
@@ -61,18 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
       amdsmi
     ];
 
-  patches = lib.optionals buildTests [
-    # should be removalable during 10.3
-    (fetchpatch2 {
-      name = "rocm-libraries pr 14753 - guard int128 for gcc 16";
-      url = "https://github.com/ROCm/rocm-libraries/commit/2474983bf1b3b928c362b795306896c5354ca443.patch?full_index=1";
-      hash = "sha256-VdXzqP1Z/SHPNCGjnpnENPcgfbFWmu5NN5Vu/FsE/s0=";
-      stripLen = 2;
-    })
-  ]
-  ++ lib.optionals buildBenchmarks [
-    ./0001-fix-amd-smi-lookup.patch
-  ];
+  patches =
+    lib.optionals buildTests [
+      # should be removalable during 10.3
+      (fetchpatch2 {
+        name = "rocm-libraries pr 14753 - guard int128 for gcc 16";
+        url = "https://github.com/ROCm/rocm-libraries/commit/2474983bf1b3b928c362b795306896c5354ca443.patch?full_index=1";
+        hash = "sha256-VdXzqP1Z/SHPNCGjnpnENPcgfbFWmu5NN5Vu/FsE/s0=";
+        stripLen = 2;
+      })
+    ]
+    ++ lib.optionals buildBenchmarks [
+      ./0001-fix-amd-smi-lookup.patch
+    ];
 
   cmakeFlags = [
     "-DHIP_CXX_COMPILER=amdclang++"
diff --git a/pkgs/development/rocm-modules/10/rocrand/default.nix b/pkgs/development/rocm-modules/10/rocrand/default.nix
index 41fc309ba859..0caf5e5f6c9f 100644
--- a/pkgs/development/rocm-modules/10/rocrand/default.nix
+++ b/pkgs/development/rocm-modules/10/rocrand/default.nix
@@ -93,7 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.rocrandTested = rocrand.override{ buildTests = true; buildBenchmarks = true; };
+  passthru.tests.rocrandTested = rocrand.override {
+    buildTests = true;
+    buildBenchmarks = true;
+  };
 
   meta = {
     description = "Generate pseudo-random and quasi-random numbers";
diff --git a/pkgs/development/rocm-modules/10/rocshmem/default.nix b/pkgs/development/rocm-modules/10/rocshmem/default.nix
index 922829880848..fbe51b12a7a6 100644
--- a/pkgs/development/rocm-modules/10/rocshmem/default.nix
+++ b/pkgs/development/rocm-modules/10/rocshmem/default.nix
@@ -18,7 +18,6 @@
   gpuTargets ? (clr.localGpuTargets or [ ]),
 }:
 
-
 let
   rocm-path = symlinkJoin {
     name = "rocm-merged";
diff --git a/pkgs/development/rocm-modules/10/rocsolver/default.nix b/pkgs/development/rocm-modules/10/rocsolver/default.nix
index 0ac31f1879a8..4a3450d2e99c 100644
--- a/pkgs/development/rocm-modules/10/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/rocsolver/default.nix
@@ -17,7 +17,7 @@
   buildBenchmarks ? false,
   gpuTargets ? (clr.localGpuTargets or [ ]),
   # for tests
-  rocsolver
+  rocsolver,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -107,7 +107,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.rocsovlerTested = rocsolver.override{ buildTests = true; buildBenchmarks = true; };
+  passthru.tests.rocsovlerTested = rocsolver.override {
+    buildTests = true;
+    buildBenchmarks = true;
+  };
 
   requiredSystemFeatures = [ "big-parallel" ];
 
diff --git a/pkgs/development/rocm-modules/10/rocsparse/default.nix b/pkgs/development/rocm-modules/10/rocsparse/default.nix
index ceaca95d61ad..094e46c3ace2 100644
--- a/pkgs/development/rocm-modules/10/rocsparse/default.nix
+++ b/pkgs/development/rocm-modules/10/rocsparse/default.nix
@@ -151,7 +151,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
 
     updateScript = rocmUpdateScript { inherit finalAttrs; };
-    tests.rocsparseTested = rocsparse.override{ buildTests = true; buildBenchmarks = true; };
+    tests.rocsparseTested = rocsparse.override {
+      buildTests = true;
+      buildBenchmarks = true;
+    };
   };
 
   meta = {
diff --git a/pkgs/development/rocm-modules/10/rocthrust/default.nix b/pkgs/development/rocm-modules/10/rocthrust/default.nix
index 3a511c8d4744..db7082a4da82 100644
--- a/pkgs/development/rocm-modules/10/rocthrust/default.nix
+++ b/pkgs/development/rocm-modules/10/rocthrust/default.nix
@@ -51,13 +51,15 @@ stdenv.mkDerivation (finalAttrs: {
     clr
   ];
 
-  buildInputs = lib.optionals buildTests [
-    gtest
-    sqlite
-  ] ++ lib.optionals buildBenchmarks [
-    gbenchmark
-    rocrand
-  ];
+  buildInputs =
+    lib.optionals buildTests [
+      gtest
+      sqlite
+    ]
+    ++ lib.optionals buildBenchmarks [
+      gbenchmark
+      rocrand
+    ];
 
   cmakeFlags = [
     "-DHIP_ROOT_DIR=${clr}"
@@ -92,7 +94,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
-  passthru.tests.rocthrustTested = rocthrust.override{ buildTests = true; buildBenchmarks = true; };
+  passthru.tests.rocthrustTested = rocthrust.override {
+    buildTests = true;
+    buildBenchmarks = true;
+  };
 
   meta = {
     description = "ROCm parallel algorithm library";
diff --git a/pkgs/development/rocm-modules/10/roctracer/default.nix b/pkgs/development/rocm-modules/10/roctracer/default.nix
index b13cfe540efa..8b21bbf35184 100644
--- a/pkgs/development/rocm-modules/10/roctracer/default.nix
+++ b/pkgs/development/rocm-modules/10/roctracer/default.nix
@@ -59,7 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     libbacktrace
     python3Packages.python
     python3Packages.cppheaderparser
-  ] ++ lib.optionals buildTests [
+  ]
+  ++ lib.optionals buildTests [
     llvm.clang-unwrapped
     llvm.llvm
   ];
diff --git a/pkgs/development/rocm-modules/10/update.nix b/pkgs/development/rocm-modules/10/update.nix
index 77d04f185ed6..c4b0a9322538 100644
--- a/pkgs/development/rocm-modules/10/update.nix
+++ b/pkgs/development/rocm-modules/10/update.nix
@@ -37,70 +37,74 @@ let
 
   # input: array of [ { tag_name: "rocm-6.x.x", }, ... ]. some entries may have bad names like rocm-test-date we want to skip
   # output: first tag_name/name that's a proper version if any
-  filter = lib.concatStringsSep " | " ([
-    "if type == \"array\" then . else [.] end"
-  ]
-  ++ lib.optionals excludePrereleases [
-    ". as $all"
-    "($all | map(select(.prerelease != true))) as $stable"
-    "if ($stable | length) > 0 then $stable else $all end"
-  ]
-  ++ [
-    "map(.tag_name // .name)"
-    "map(select(test(\"${tagRegex}\")))"
-    "map(capture(\"${tagRegex}\").v)"
-  ]
-  ++ lib.optionals (maxMajor != null) [
-    "map(select((split(\".\")[0] | tonumber) <= ${toString maxMajor}))"
-  ]
-  ++ [
-    # Non-numeric components (e.g. post1, b) sort after the numeric ones of the same base version
-    "sort_by(split(\".\") | map(if test(\"^[0-9]+$\") then tonumber else 999999 end))"
-    "last // empty"
-  ]);
+  filter = lib.concatStringsSep " | " (
+    [
+      "if type == \"array\" then . else [.] end"
+    ]
+    ++ lib.optionals excludePrereleases [
+      ". as $all"
+      "($all | map(select(.prerelease != true))) as $stable"
+      "if ($stable | length) > 0 then $stable else $all end"
+    ]
+    ++ [
+      "map(.tag_name // .name)"
+      "map(select(test(\"${tagRegex}\")))"
+      "map(capture(\"${tagRegex}\").v)"
+    ]
+    ++ lib.optionals (maxMajor != null) [
+      "map(select((split(\".\")[0] | tonumber) <= ${toString maxMajor}))"
+    ]
+    ++ [
+      # Non-numeric components (e.g. post1, b) sort after the numeric ones of the same base version
+      "sort_by(split(\".\") | map(if test(\"^[0-9]+$\") then tonumber else 999999 end))"
+      "last // empty"
+    ]
+  );
 
-  updateScript = writeScript "update.sh" (''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl jq common-updater-scripts
-    set -euo pipefail
+  updateScript = writeScript "update.sh" (
+    ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p curl jq common-updater-scripts
+      set -euo pipefail
 
-    fetch_releases() {
-      local api_url="https://api.github.com/repos/${owner}/${repo}/${page}"
-      if [ "${page}" = "releases" ]; then
-        api_url="$api_url?per_page=4"
-      fi
-      >&2 echo $api_url
-      curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "$api_url"
-    }
+      fetch_releases() {
+        local api_url="https://api.github.com/repos/${owner}/${repo}/${page}"
+        if [ "${page}" = "releases" ]; then
+          api_url="$api_url?per_page=4"
+        fi
+        >&2 echo $api_url
+        curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "$api_url"
+      }
 
-    find_valid_version() {
-      local releases="$1"
-      echo "$releases" | jq -cM >&2
-      >&2 echo 'jq -r ${filter}'
-      echo "$releases" | jq -r '${filter}'
-    }
+      find_valid_version() {
+        local releases="$1"
+        echo "$releases" | jq -cM >&2
+        >&2 echo 'jq -r ${filter}'
+        echo "$releases" | jq -r '${filter}'
+      }
 
-    releases="$(fetch_releases)"
-    version="$(find_valid_version "$releases")"
+      releases="$(fetch_releases)"
+      version="$(find_valid_version "$releases")"
 
-    if [ -z "$version" ]; then
-      echo "No valid version found in the fetched release(s)." >&2
-      exit 1
-    fi
+      if [ -z "$version" ]; then
+        echo "No valid version found in the fetched release(s)." >&2
+        exit 1
+      fi
 
-    IFS='.' read -ra version_arr <<< "$version"
+      IFS='.' read -ra version_arr <<< "$version"
 
-    >&2 echo parsed version "''${version_arr[0]}" from "$version"
-  ''
-  + lib.optionalString (maxMajor != null) ''
-    >&2 echo "''${version_arr[0]}"
-    if (( ''${version_arr[0]} > ${toString maxMajor} )); then
-      echo "'rocmPackages.${pname}' is already at its maximum allowed version.''\nAny further upgrades should go into 'rocmPackages_${toString (maxMajor + 1)}.${pname}'." >&2
-      exit 1
-    fi
-  ''
-  + ''
-    update-source-version rocmPackages${packageSuffix}.${pname} "$version" --ignore-same-hash
-  '');
+      >&2 echo parsed version "''${version_arr[0]}" from "$version"
+    ''
+    + lib.optionalString (maxMajor != null) ''
+      >&2 echo "''${version_arr[0]}"
+      if (( ''${version_arr[0]} > ${toString maxMajor} )); then
+        echo "'rocmPackages.${pname}' is already at its maximum allowed version.''\nAny further upgrades should go into 'rocmPackages_${toString (maxMajor + 1)}.${pname}'." >&2
+        exit 1
+      fi
+    ''
+    + ''
+      update-source-version rocmPackages${packageSuffix}.${pname} "$version" --ignore-same-hash
+    ''
+  );
 in
 [ updateScript ]
