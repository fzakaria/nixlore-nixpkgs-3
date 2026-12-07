From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/67] rocmPackages_10.composable_kernel: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:05:27 +0000
Message-ID: <598757.patch.75598cbda42b@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/75598cbda42b00070ecb2393c02bc3f6812cd2d4
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130527.YfHdVfIApa6CJWfsBLppjlr_d-TaIcq91Q1C8n61tLk@z>

Notes:
- upstream introduced a split several folders and cmake targets into
  multiple instances changing the required make targets
- added dlKernels targets
- attempted to include more targets for !miOpenReqLibsOnly libs
- split the groups that run for an hour or more into smaller pieces
- exposed the tensorOpBuilder to better enable overlaying the package
- tests require somewhat convoluted set of flags to run and/or not
  interfere with the build.
- tests build a large set of targets and take hours to run and cannot
  share the partial parts based builds
---
 .../10/composable_kernel/base.nix             |  73 ++++--
 .../10/composable_kernel/default.nix          | 236 +++++++++++++++---
 pkgs/development/rocm-modules/10/default.nix  |  10 +-
 3 files changed, 252 insertions(+), 67 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
index ef7304291ed4..a8416c79a1b8 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
@@ -20,11 +20,9 @@
   # and building specific instances, as done with ck4inductor/torch
   miOpenReqLibsOnly ? true,
   withDeprecatedKernels ? false,
+  dlKernels ? false,
   gpuTargets ? (
     clr.localGpuTargets or [
-      "gfx900"
-      "gfx906"
-      "gfx908"
       "gfx90a"
       "gfx942"
       "gfx950"
@@ -43,8 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     exit 1
   '';
 
+  preConfigure = lib.optionalString buildTests ''
+    # copy so build doesn't fail on unwritable gtest directory
+    cp -r ${gtest.src} test/googletest-src
+  '';
+
   pname = "composable_kernel_base";
-  version = "7.2.4";
+  version = "10.0";
 
   outputs = [
     "out"
@@ -59,12 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       projectRoot
       "shared"
     ];
-    hash = "sha256-Zs6wwPmys1kUlgDD4XzKKw273nH/Ur3HtuYxJjvjDs0=";
+    hash = "sha256-zwJ8jPv9gtMc0PHNQuu6R0kgO59uDfPtrVZ8Tv3Wwjs=";
   };
   sourceRoot = "${finalAttrs.src.name}/${projectRoot}";
 
@@ -95,14 +98,9 @@ stdenv.mkDerivation (finalAttrs: {
   env.MALLOC_CONF = "background_thread:true,metadata_thp:auto,dirty_decay_ms:10000,muzzy_decay_ms:10000";
 
   cmakeFlags = [
-    (lib.cmakeBool "MIOPEN_REQ_LIBS_ONLY" miOpenReqLibsOnly)
-    (lib.cmakeBool "BUILD_MHA_LIB" (!miOpenReqLibsOnly))
-    (lib.cmakeBool "DISABLE_DL_KERNELS" true)
     (lib.cmakeBool "DISABLE_DPP_KERNELS" true)
     (lib.cmakeBool "CK_TIME_KERNEL" false)
-    "-DCMAKE_MODULE_PATH=${clr}/hip/cmake"
-    "-DCMAKE_POLICY_DEFAULT_CMP0069=NEW"
-    "-DDL_KERNELS=OFF"
+    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${clr}/hip/cmake")
     # CK_USE_CODEGEN Required for migraphx which uses device_gemm_multiple_d.hpp
     # but migraphx requires an incompatible fork of CK and fails anyway
     # "-DCK_USE_CODEGEN=ON"
@@ -110,28 +108,46 @@ stdenv.mkDerivation (finalAttrs: {
     # "-DDTYPES=fp32;fp16;fp8;bf16;int8"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DBUILD_DEV=OFF"
-    "-DBUILD_MHA_LIB=ON"
-    "-DROCM_PATH=${clr}"
-    "-DENABLE_CLANG_CPP_CHECKS=OFF"
-    "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
+    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    (lib.cmakeFeature "BUILD_DEV" "OFF")
+    (lib.cmakeFeature "BUILD_MHA_LIB" "ON")
+    (lib.cmakeFeature "ROCM_PATH" "${clr}")
+    (lib.cmakeFeature "ENABLE_CLANG_CPP_CHECKS" "OFF")
+    (lib.cmakeFeature "CMAKE_HIP_COMPILER_ROCM_ROOT" "${clr}")
 
     # FP8 can build for 908/90a but very slow build
     # and produces unusably slow kernels that are huge
-    "-DCK_USE_FP8_ON_UNSUPPORTED_ARCH=OFF"
+    (lib.cmakeFeature "CK_USE_FP8_ON_UNSUPPORTED_ARCH" "OFF")
   ]
-  ++ lib.optionals (gpuTargets != [ ]) [
+  ++ lib.optionals (!(buildTests || buildExamples)) [
+    # test require MIOPEN_REQ_LIBS_ONLY to be false to build
+    (lib.cmakeBool "MIOPEN_REQ_LIBS_ONLY" miOpenReqLibsOnly)
+    (lib.cmakeBool "BUILD_MHA_LIB" (!miOpenReqLibsOnly))
+    (lib.cmakeBool "DISABLE_DL_KERNELS" (!dlKernels))
+  ]
+  ++ lib.optionals (gpuTargets != [ ] && !(buildTests || buildExamples)) [
     # We intentionally set GPU_ARCHS and not AMD/GPU_TARGETS
     # per readme this is required if archs are dissimilar
     # In rocm-6.3.x not setting any arch flag worked
     # but setting dissimilar arches always failed
-    "-DGPU_ARCHS=${lib.concatStringsSep ";" gpuTargets}"
+    (lib.cmakeFeature "GPU_ARCHS" "${lib.concatStringsSep ";" gpuTargets}")
+  ]
+  ++ lib.optionals (buildTests || buildExamples) [
+    # Flags required for tests to build
+    (lib.cmakeFeature "GPU_TARGETS" "${lib.concatStringsSep ";" gpuTargets}")
+    (lib.cmakeFeature "MIOPEN_REQ_LIBS_ONLY" "OFF")
+
+    # make sure not to build the expensive target
+    (lib.cmakeBool "BUILD_MHA_LIB" false)
+    (lib.cmakeBool "DISABLE_DL_KERNELS" true)
+    (lib.cmakeBool "BUILD_CK_TILE_FMHA_TESTS" true)
+    (lib.cmakeBool "BUILD_CK_TILE_ENGINE_TESTS" true)
   ]
   ++ lib.optionals buildTests [
-    "-DGOOGLETEST_DIR=${gtest.src}" # Custom linker names
+    (lib.cmakeFeature "BUILD_TESTING" "ON")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GTEST" "googletest-src")
   ];
 
   patches = [
@@ -180,11 +196,16 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
-    inherit gpuTargets miOpenReqLibsOnly;
+    inherit gpuTargets miOpenReqLibsOnly dlKernels;
     composable_kernel_src = "${finalAttrs.src}/${projectRoot}";
 
     updateScript = rocmUpdateScript { inherit finalAttrs; };
-    anyGfx9Target = lib.lists.any (lib.strings.hasPrefix "gfx9") gpuTargets;
+    #https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/composablekernel/profiler/src/CMakeLists.txt#L265C35-L265C48
+    anySupportedGfxTarget = lib.lists.any (s:
+      lib.strings.hasPrefix "gfx9" s ||
+      lib.strings.hasPrefix "gfx11" s ||
+      lib.strings.hasPrefix "gfx12" s
+    ) gpuTargets;
     anyMfmaTarget =
       (lib.lists.intersectLists gpuTargets [
         "gfx908"
diff --git a/pkgs/development/rocm-modules/10/composable_kernel/default.nix b/pkgs/development/rocm-modules/10/composable_kernel/default.nix
index ae0707fabbd0..db875b658acb 100644
--- a/pkgs/development/rocm-modules/10/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/10/composable_kernel/default.nix
@@ -4,9 +4,14 @@
   composable_kernel_base,
 }:
 
+# Notes on names:
+# https://github.com/ROCm/rocm-libraries/pull/5945 split out instances used by multiple layouts into separate folders
+# where the make target used to be 'device_{folder}_instance' in some cases it is now 'device_{folder}_{layout}_instance'
+# miOpenReqLibsOnly layouts include only 'nhwgc' and 'ndhwgc' as of 10.0.
 let
-  inherit (composable_kernel_base) miOpenReqLibsOnly;
+  inherit (composable_kernel_base) miOpenReqLibsOnly dlKernels;
   parts = {
+    # will fail to find targets if there are no gfx9* targets in the list
     _mha = {
       enabled = !miOpenReqLibsOnly;
       # mha takes ~3hrs on 64 cores on an EPYC milan system at ~2.5GHz
@@ -20,7 +25,15 @@ let
         "device_mha_instance"
       ];
       extraCmakeFlags = [ "-DHIP_CLANG_NUM_PARALLEL_JOBS=2" ];
+      onlyFor = [
+        "gfx942"
+        "gfx950"
+        "gfx90a"
+      ];
     };
+
+    # custom targets see:
+    # https://github.com/ROCm/rocm-libraries/blob/therock-10.0/projects/composablekernel/library/src/tensor_operation_instance/gpu/CMakeLists.txt
     gemm_multiply_multiply = {
       enabled = !miOpenReqLibsOnly;
       targets = [
@@ -30,69 +43,196 @@ let
       onlyFor = [
         "gfx942"
         "gfx950"
+        "gfx1100"
+        "gfx1101"
+        "gfx1102"
+        "gfx1103"
+        "gfx1150"
+        "gfx1151"
+        "gfx1152"
+        "gfx1153"
+        "gfx1200"
+        "gfx1201"
       ];
     };
     gemm_multiply_multiply_wp = {
       enabled = !miOpenReqLibsOnly;
       targets = [
         "device_gemm_multiply_multiply_wp_instance"
+        "device_gemm_universal_preshuffle_instance"
       ];
       extraCmakeFlags = [ "-DHIP_CLANG_NUM_PARALLEL_JOBS=2" ];
       onlyFor = [
         "gfx942"
         "gfx950"
+        "gfx1200"
+        "gfx1201"
+      ];
+    };
+    gemm_ab_scale = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_gemm_ab_scale_instance"
+        "device_gemm_blockscale_wp_instance"
+      ];
+      onlyFor = [
+        "gfx942"
+        "gfx950"
+        "gfx1100"
+        "gfx1101"
+        "gfx1102"
+        "gfx1103"
+        "gfx1150"
+        "gfx1151"
+        "gfx1152"
+        "gfx1153"
+        "gfx1200"
+        "gfx1201"
+      ];
+    };
+    gemm_mx = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_gemm_mx_instance"
+      ];
+      onlyFor = [
+        "gfx950"
+      ];
+    };
+    contraction = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_contraction_bilinear_instance"
+        "device_contraction_scale_instance"
+      ];
+      onlyFor = [
+        "gfx942"
+        "gfx950"
+        "gfx1100"
+        "gfx1101"
+        "gfx1102"
+        "gfx1103"
+        "gfx1150"
+        "gfx1151"
+        "gfx1152"
+        "gfx1153"
+        "gfx1200"
+        "gfx1201"
+      ];
+    };
+    gemm_bilinear = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_gemm_bilinear_instance"
+      ];
+      onlyFor = [
+        "gfx1100"
+        "gfx1101"
+        "gfx1102"
+        "gfx1103"
+        "gfx1150"
+        "gfx1151"
+        "gfx1152"
+        "gfx1153"
+        "gfx1200"
+        "gfx1201"
+      ];
+    };
+    grouped_conv_bwd1 = {
+      targets = [
+        "device_grouped_conv2d_bwd_weight_nhwgc_instance"
+      ];
+    };
+    grouped_conv_bwd2 = {
+      targets = [
+        "device_grouped_conv2d_bwd_data_nhwgc_instance"
       ];
     };
-    grouped_conv_bwd = {
+    grouped_conv_bwd3 = {
+      enabled = !miOpenReqLibsOnly;
       targets = [
-        "device_grouped_conv1d_bwd_weight_instance"
-        "device_grouped_conv2d_bwd_data_instance"
-        "device_grouped_conv2d_bwd_weight_instance"
+        "device_grouped_conv1d_bwd_weight_gnwc_instance"
+        "device_grouped_conv2d_bwd_data_gnhwc_instance"
+        "device_grouped_conv2d_bwd_data_ngchw_instance"
+        "device_grouped_conv2d_bwd_weight_gnhwc_instance"
+        "device_grouped_conv2d_bwd_weight_ngchw_instance"
       ];
     };
-    grouped_conv_fwd = {
+    grouped_conv_fwd1 = {
       targets = [
-        "device_grouped_conv1d_fwd_instance"
-        "device_grouped_conv2d_fwd_instance"
-        "device_grouped_conv2d_fwd_bias_bnorm_clamp_instance"
-        "device_grouped_conv2d_fwd_bias_clamp_instance"
-        "device_grouped_conv2d_fwd_clamp_instance"
-        "device_grouped_conv2d_fwd_dynamic_op_instance"
+        "device_grouped_conv2d_fwd_bias_bnorm_clamp_nhwgc_instance"
+        "device_grouped_conv2d_fwd_bias_clamp_nhwgc_instance"
+        "device_grouped_conv2d_fwd_clamp_nhwgc_instance"
       ];
     };
+    grouped_conv_fwd2 = {
+      targets = [
+        "device_grouped_conv2d_fwd_dynamic_op_nhwgc_instance"
+        "device_grouped_conv2d_fwd_nhwgc_instance"
+      ];
+    };
+    grouped_conv_fwd3 = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_grouped_conv1d_fwd_gnwc_instance"
+        "device_grouped_conv2d_fwd_gnhwc_instance"
+        "device_grouped_conv2d_fwd_ngchw_instance"
+      ];
+    };
+
     grouped_conv_bwd_3d1 = {
       targets = [
-        "device_grouped_conv3d_bwd_data_instance"
-        "device_grouped_conv3d_bwd_data_bilinear_instance"
-        "device_grouped_conv3d_bwd_data_scale_instance"
+        "device_grouped_conv3d_bwd_data_bilinear_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_data_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_data_scale_ndhwgc_instance"
       ];
     };
     grouped_conv_bwd_3d2 = {
       targets = [
-        "device_grouped_conv3d_bwd_weight_instance"
-        "device_grouped_conv3d_bwd_weight_bilinear_instance"
-        "device_grouped_conv3d_bwd_weight_scale_instance"
+        "device_grouped_conv3d_bwd_weight_bilinear_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_weight_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_weight_scale_ndhwgc_instance"
+      ];
+    };
+    grouped_conv_bwd_3d3 = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_grouped_conv3d_bwd_data_gndhwc_instance"
+        "device_grouped_conv3d_bwd_data_ngcdhw_instance"
+        "device_grouped_conv3d_bwd_weight_gndhwc_instance"
+        "device_grouped_conv3d_bwd_weight_ngcdhw_instance"
       ];
     };
     grouped_conv_fwd_3d1 = {
       targets = [
-        "device_grouped_conv3d_fwd_instance"
-        "device_grouped_conv3d_fwd_clamp_instance"
-        "device_grouped_conv3d_fwd_bias_bnorm_clamp_instance"
-        "device_grouped_conv3d_fwd_bias_clamp_instance"
-        "device_grouped_conv3d_fwd_bilinear_instance"
-        "device_grouped_conv3d_fwd_convinvscale_instance"
-        "device_grouped_conv3d_fwd_convscale_instance"
-        "device_grouped_conv3d_fwd_convscale_add_instance"
+        "device_grouped_conv3d_fwd_convinvscale_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_convscale_add_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_convscale_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_ndhwgc_instance"
       ];
     };
     grouped_conv_fwd_3d2 = {
       targets = [
-        "device_grouped_conv3d_fwd_convscale_relu_instance"
-        "device_grouped_conv3d_fwd_dynamic_op_instance"
-        "device_grouped_conv3d_fwd_scale_instance"
-        "device_grouped_conv3d_fwd_scaleadd_ab_instance"
-        "device_grouped_conv3d_fwd_scaleadd_scaleadd_relu_instance"
+        "device_grouped_conv3d_fwd_bias_bnorm_clamp_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_bias_clamp_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_bilinear_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_clamp_ndhwgc_instance"
+      ];
+    };
+    grouped_conv_fwd_3d3 = {
+      targets = [
+        "device_grouped_conv3d_fwd_convscale_relu_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_dynamic_op_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_scale_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_scaleadd_ab_ndhwgc_instance"
+        "device_grouped_conv3d_fwd_scaleadd_scaleadd_relu_ndhwgc_instance"
+      ];
+    };
+    grouped_conv_fwd_3d4 = {
+      enabled = !miOpenReqLibsOnly;
+      targets = [
+        "device_grouped_conv3d_fwd_gndhwc_instance"
+        "device_grouped_conv3d_fwd_ngcdhw_instance"
       ];
     };
     grouped_conv_fwd_nd = {
@@ -136,7 +276,6 @@ let
       enabled = !miOpenReqLibsOnly;
       targets = [
         "device_gemm_universal_reduce_instance"
-        "device_gemm_universal_streamk_instance"
       ];
     };
     gemm_other1 = {
@@ -144,7 +283,6 @@ let
       targets = [
         "device_gemm_instance"
         "device_gemm_b_scale_instance"
-        "device_gemm_ab_scale_instance"
         "device_gemm_add_instance"
         "device_gemm_add_add_fastgelu_instance"
         "device_gemm_add_fastgelu_instance"
@@ -158,13 +296,11 @@ let
         "device_gemm_add_relu_add_layernorm_instance"
         "device_gemm_add_silu_instance"
         "device_gemm_bias_add_reduce_instance"
-        "device_gemm_bilinear_instance"
         "device_gemm_fastgelu_instance"
         "device_gemm_multi_abd_instance"
         "device_gemm_multiply_add_instance"
         "device_gemm_reduce_instance"
         "device_gemm_splitk_instance"
-        "device_gemm_streamk_instance"
       ];
     };
     conv = {
@@ -221,6 +357,20 @@ let
         "device_transpose_instance"
       ];
     };
+    dl_kernels = {
+      enabled = dlKernels;
+      targets = [
+        "device_batched_gemm_multi_d_instance"
+        "device_grouped_conv1d_bwd_weight_gnwc_instance"
+        "device_grouped_conv1d_bwd_weight_nwgc_instance"
+        "device_grouped_conv2d_bwd_weight_nhwgc_instance"
+        "device_grouped_conv2d_bwd_weight_gnhwc_instance"
+        "device_grouped_conv2d_bwd_weight_ngchw_instance"
+        "device_grouped_conv3d_bwd_weight_ndhwgc_instance"
+        "device_grouped_conv3d_bwd_weight_gndhwc_instance"
+        "device_grouped_conv3d_bwd_weight_ngcdhw_instance"
+      ];
+    };
   };
   tensorOpBuilder =
     {
@@ -310,10 +460,24 @@ composable_kernel_base.overrideAttrs (
     '';
     passthru = old.passthru // {
       parts = composable_kernel_parts;
+      tensorOpBuilder = tensorOpBuilder;
+      tests.composablekernelTested =
+        (composable_kernel_base.override {
+          buildTests = true;
+          buildExamples = true;
+          # no need to test all targets, pick one
+          gpuTargets = [ "gfx90a" ];
+        }).overrideAttrs
+          (_: {
+            preBuild = ''
+              makeFlagsArray+=(tests examples)
+            '';
+            meta.broken = false;
+          });
     };
     meta = old.meta // {
       # Builds without any gfx9 fail
-      broken = !finalAttrs.passthru.anyGfx9Target;
+      broken = !finalAttrs.passthru.anySupportedGfxTarget;
     };
   }
 )
diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 656fd9cc7d5c..30e24da0e90c 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -166,12 +166,12 @@ let
 
       #hipsparselt = self.callPackage ./hipsparselt { };
 
-      #composable_kernel_base = self.callPackage ./composable_kernel/base.nix { };
-      #composable_kernel = self.callPackage ./composable_kernel { };
+      composable_kernel_base = self.callPackage ./composable_kernel/base.nix { };
+      composable_kernel = self.callPackage ./composable_kernel { };
 
-      #ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
-      #  inherit (self) composable_kernel rocm-toolchain;
-      #};
+      ck4inductor = pyPackages.callPackage ./composable_kernel/ck4inductor.nix {
+        inherit (self) composable_kernel rocm-toolchain;
+      };
 
       half = self.callPackage ./half { };
 
