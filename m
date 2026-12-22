From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-modelopt: 0.48.0 -> 0.49.0
Date: Tue, 22 Dec 2026 23:59:05 +0000
Message-ID: <606211.patch.04c2e360b7b0@nixpkgs.nixlore.dev>
In-Reply-To: <606211@nixpkgs.nixlore.dev>
References: <606211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606211/commits/04c2e360b7b0488a74aa4a2b39bee0cdca62b62e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/Model-Optimizer/compare/0.48.0...0.49.0

Changelog: https://github.com/NVIDIA/Model-Optimizer/blob/0.49.0/CHANGELOG.rst
---
 .../nvidia-modelopt/default.nix               | 87 ++++++++++++++-----
 1 file changed, 66 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/nvidia-modelopt/default.nix b/pkgs/development/python-modules/nvidia-modelopt/default.nix
index d05f4e049d82..e4e26e638a29 100644
--- a/pkgs/development/python-modules/nvidia-modelopt/default.nix
+++ b/pkgs/development/python-modules/nvidia-modelopt/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
 
   nix-update-script,
   python,
@@ -58,6 +57,7 @@
   typeguard,
 
   # tests
+  pytest-rerunfailures,
   pytest-timeout,
   pytestCheckHook,
   timm,
@@ -68,28 +68,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nvidia-modelopt";
-  version = "0.48.0";
+  version = "0.49.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "Model-Optimizer";
     tag = finalAttrs.version;
-    hash = "sha256-yxG+FMxA0RS7BdaCclzQ/DyNBMXoAB9R1pKZpyrRXUc=";
+    hash = "sha256-bZpGfe3XxddR7VRWVG2Nl+HAXawI4zInOhzrSF+gDhE=";
   };
 
-  patches = [
-    # Allow setuptools-scm 10, which Nixpkgs has, as a build requirement again
-    # https://github.com/NVIDIA/Model-Optimizer/pull/3022
-    (fetchpatch2 {
-      name = "allow-setuptools-scm-10.patch";
-      url = "https://github.com/NVIDIA/Model-Optimizer/commit/607263d4b00b48eba2972e94af8b67666a67048a.patch?full_index=1";
-      hash = "sha256-ezf36wbLjg4CLrsU9Tj18CNNCMB3uWYwiMJvkmX6Ruw=";
-    })
-  ];
-
-  # Don't apply upstream's per-test wall-clock timeouts (60s for unit tests): the ONNX tests that run a large Conv
-  # (test_conv_isinf_*) exceed them on busy builders.
+  # Don't apply upstream's per-test wall-clock timeouts: the ONNX tests that run a large Conv (test_conv_isinf_*)
+  # exceed them on busy builders.
   postPatch = ''
     substituteInPlace tests/conftest.py \
       --replace-fail \
@@ -122,7 +112,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    # Left out: cupy-cuda12x, an optional GPU accelerator for INT4 ONNX quantization, which falls back to NumPy.
+    # Left out: CuPy, an optional GPU accelerator for INT4 ONNX quantization, which falls back to NumPy.
     onnx = [
       cppimport
       lief
@@ -135,7 +125,7 @@ buildPythonPackage (finalAttrs: {
       onnxslim
       polygraphy
     ];
-    # 0.48.0 is tested with transformers 5.5 to 5.18 and warns on import with newer ones.
+    # 0.49.0 is tested with transformers 5.5 to 5.23 and warns on import with newer ones.
     # Left out: wonderwords, used to generate the RULER calibration dataset for sparse attention, isn't packaged.
     hf = [
       accelerate
@@ -192,6 +182,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    pytest-rerunfailures
     pytest-timeout
     pytestCheckHook
     timm
@@ -201,7 +192,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.onnx;
 
-  # Drop the coverage and pytest-instafail options.
+  # Keep only strict marker checking; drop upstream's coverage, pytest-instafail and rerun options.
   pytestFlags = [
     "-oaddopts=--strict-markers"
   ];
@@ -216,14 +207,67 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTestPaths = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # ONNX Runtime 1.32 rejects FP16 scales in QLinear* nodes on aarch64.
+    "tests/unit/onnx/quantization/test_dla_qdq_rules.py::test_dla_quantizes_adjacent_layers"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Div-scalar_shape2-True-True-False-fp16]"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Div-scalar_shape2-True-True-True-fp16]"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Mul-scalar_shape0-False-True-False-fp16]"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Mul-scalar_shape0-False-True-True-fp16]"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Mul-scalar_shape1-False-True-False-fp16]"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Mul-scalar_shape1-False-True-True-fp16]"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Pad-scalar_shape3-True-True-False-fp16]"
+    "tests/unit/onnx/quantization/test_dla_scalar_constants.py::test_dla_preserves_scalar_operator_constants[Pad-scalar_shape3-True-True-True-fp16]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-scale-False-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-scale-False-fp16-True]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-scale-True-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-scale-True-fp16-True]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-zero_point-False-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-zero_point-False-fp16-True]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-zero_point-True-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[scalar-zero_point-True-fp16-True]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-scale-False-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-scale-False-fp16-True]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-scale-True-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-scale-True-fp16-True]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-zero_point-False-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-zero_point-False-fp16-True]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-zero_point-True-fp16-False]"
+    "tests/unit/onnx/quantization/test_quantization_initializer_names.py::test_quantization_preserves_existing_parameter_initializers[vector-zero_point-True-fp16-True]"
+
     # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
     # RuntimeError: Failed to initialize cpuinfo!
-    # (torch queries it to cast to float16 on the CPU, which the GGML formats do for their scales.)
     # This one also fails outside the sandbox on aarch64 (an NVIDIA GB10): oneDNN can't create a float16 convolution
     "tests/unit/torch/opt/test_chaining.py::test_chained_modes_preserve_forward_patching_during_quantize"
+
+    # ONNX Runtime's INT8 kernels on aarch64 differ from eager beyond this test's tolerance
+    # (absolute error up to 0.021 observed).
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_activation_only_pooling[int8-all]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_activation_only_pooling[int8-pool-only]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_fp16_int4_awq_at_opset23"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp16-small-weights-dtype0]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp16-small-weights-dtype1]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp16-zero-activation-calibration-dtype0]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp16-zero-activation-calibration-dtype1]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp16-zero-weights-dtype0]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp16-zero-weights-dtype1]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp32-small-weights-dtype1]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp32-zero-activation-calibration-dtype1]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_small_calibrated_fp8_weights[fp32-zero-weights-dtype1]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_int8_pool_only_fp16_keeps_small_scale"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_int8_scale_underflow_matches_eager_or_rejects[fp16-source-weights]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_int8_scale_underflow_matches_eager_or_rejects[fp16-weights]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_int8_scale_underflow_matches_eager_or_rejects[half-qdq]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_int8_scale_underflow_matches_eager_or_rejects[half-qdq-subnormal]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_int8_scale_underflow_matches_eager_or_rejects[half-qdq-subnormal-output]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_eager_types_when_capture_bypasses_quantized_linear[int4]"
+    "tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_int8_fp16_bias_preserves_source_dtype"
     "tests/unit/torch/quantization/test_forward_patching.py::test_quantize_calibration_calls_quantizers_with_runtime_forward_patch"
     "tests/unit/torch/quantization/test_ggml_backend.py"
     "tests/unit/torch/quantization/test_ggml_gptq.py"
+    "tests/unit/torch/quantization/test_gsq_candidates.py::test_alternatives_can_change_native_fields_and_improve_reconstruction"
+    "tests/unit/torch/quantization/test_gsq_candidates.py::test_common_scale_uses_native_rounding_and_preserves_selected_fields"
+    "tests/unit/torch/quantization/test_gsq_candidates.py::test_incumbent_preserves_external_payload_and_decoding"
+    "tests/unit/torch/quantization/test_gsq_candidates.py::test_zero_scale_keeps_one_candidate_and_canonical_zero_payload"
     "tests/unit/torch/quantization/test_int8_tensor.py::test_int8_compress_keeps_small_fp16_channel"
     "tests/unit/torch/quantization/test_int8_tensor.py::test_int8_quantize_matches_fp32[layout0-weight0-dtype0]"
     "tests/unit/torch/quantization/test_int8_tensor.py::test_int8_quantize_matches_fp32[layout1-weight1-dtype0]"
@@ -234,6 +278,7 @@ buildPythonPackage (finalAttrs: {
     "tests/unit/torch/quantization/test_lsq.py::TestEnableLSQ::test_learnable_amax_uses_input_dtype[dtype0]"
     "tests/unit/torch/quantization/test_lsq.py::TestLSQWeightIteration::test_multiple_singular_weight_quantizers_use_their_weight_dtypes"
     "tests/unit/torch/quantization/test_q8_0.py"
+    "tests/unit/torch/quantization/test_repair_formats.py"
     "tests/unit/torch/quantization/test_tensor_quant_cpu.py::TestFakeTensorQuantCPU::test_overflow_fp16"
     "tests/unit/torch/quantization/test_tensor_quant_cpu.py::test_registered_cpu_quantize_matches_eager[block-dtype1]"
     "tests/unit/torch/quantization/test_tensor_quant_cpu.py::test_registered_cpu_quantize_matches_eager[per_axis-dtype1]"
@@ -243,7 +288,7 @@ buildPythonPackage (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   passthru = {
-    # nix-update's default source, the releases feed, also lists upstream's development tags (such as 0.48.0dev) as
+    # nix-update's default source, the releases feed, also lists upstream's development tags (such as 0.50.0dev) as
     # stable versions. GitHub's release list leaves them out and marks the release candidates as prereleases.
     updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
   }
@@ -284,7 +329,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Library of model optimization techniques such as quantization, pruning, distillation and speculative decoding";
     homepage = "https://github.com/NVIDIA/Model-Optimizer";
-    changelog = "https://github.com/NVIDIA/Model-Optimizer/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    changelog = "https://github.com/NVIDIA/Model-Optimizer/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ connorbaker ];
     teams = [ lib.teams.cuda ];
