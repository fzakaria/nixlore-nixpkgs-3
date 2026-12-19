From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] onnxruntime: fix tests with OpenVINO 2026.5
Date: Sat, 19 Dec 2026 09:47:48 +0000
Message-ID: <604585.patch.446bc994caca@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585/commits/446bc994caca90add642f4fa2e8611956380b3b6
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (claude-fable-5-2, gpt-6.2-astra, gemini-4-neon)
---
 .../openvino-ep-bind-empty-inputs.patch            | 14 ++++++++++++++
 pkgs/by-name/on/onnxruntime/package.nix            | 11 +++++++++++
 .../skip-openvino-bitshift-by-bit-width-test.patch | 11 +++++++++++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch
 create mode 100644 pkgs/by-name/on/onnxruntime/skip-openvino-bitshift-by-bit-width-test.patch

diff --git a/pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch b/pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch
new file mode 100644
index 000000000000..58c3dc25f5cd
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch
@@ -0,0 +1,14 @@
+--- a/onnxruntime/core/providers/openvino/ov_interface.h
++++ b/onnxruntime/core/providers/openvino/ov_interface.h
+@@ -123,7 +123,10 @@
+         !cached_binding.tensor_ptr ||
+         cached_binding.tensor_ptr->get_shape() != shape) {
+       cached_binding.tensor_ptr.reset();
+-      auto ov_tensor = std::make_shared<ov::Tensor>(type, shape, const_cast<void*>(ort_ptr));
++      // ORT passes a null buffer for zero-element tensors, which OpenVINO rejects in set_tensor.
++      auto ov_tensor = (!ort_ptr && ov::shape_size(shape) == 0)
++                           ? std::make_shared<ov::Tensor>(type, shape)
++                           : std::make_shared<ov::Tensor>(type, shape, const_cast<void*>(ort_ptr));
+       ovInfReq.set_tensor(name, *ov_tensor);
+       cached_binding = {std::move(ov_tensor), ort_ptr};
+     }
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 28c3e21cc775..1c08d6f28251 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -132,6 +132,17 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # Patch adapted from https://gitlab.alpinelinux.org/alpine/aports/-/raw/462dfe0eb4b66948fe48de44545cc22bb64fdf9f/community/onnxruntime/0001-Remove-MATH_NO_EXCEPT-macro.patch
     ./remove-MATH_NO_EXCEPT-macro.patch
   ]
+  ++ lib.optionals openvinoSupport [
+    # OpenVINO 2026.5 keeps unused empty graph inputs (such as Resize `roi`) as static `[0]`
+    # parameters and rejects the null data pointer ORT passes for zero-element tensors.
+    # https://github.com/microsoft/onnxruntime/issues/34725
+    ./openvino-ep-bind-empty-inputs.patch
+
+    # OpenVINO 2026.5 converts u32 to i32 on CPU and floors Divide when pythondiv=true
+    # (openvinotoolkit/openvino#38588), turning uint32 right-shift by bit width into UINT32_MAX.
+    # https://github.com/openvinotoolkit/openvino/issues/41343
+    ./skip-openvino-bitshift-by-bit-width-test.patch
+  ]
   ++ lib.optionals cudaSupport [
     # Drop the orphaned ShardedMoE CUDA contrib op, whose ft_moe backend was removed upstream
     # Fix submitted upstream: https://github.com/microsoft/onnxruntime/pull/31139
diff --git a/pkgs/by-name/on/onnxruntime/skip-openvino-bitshift-by-bit-width-test.patch b/pkgs/by-name/on/onnxruntime/skip-openvino-bitshift-by-bit-width-test.patch
new file mode 100644
index 000000000000..e2b97d609e9a
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime/skip-openvino-bitshift-by-bit-width-test.patch
@@ -0,0 +1,11 @@
+--- a/onnxruntime/test/providers/cpu/math/element_wise_ops_test.cc
++++ b/onnxruntime/test/providers/cpu/math/element_wise_ops_test.cc
+@@ -4634,7 +4634,7 @@
+   test.AddInput<uint32_t>("X", {3}, {16, 4, 1});
+   test.AddInput<uint32_t>("Y", {3}, {32, 32, 32});
+   test.AddOutput<uint32_t>("Z", {3}, {0, 0, 0});
+-  test.Run(OpTester::ExpectResult::kExpectSuccess, "", {kDmlExecutionProvider});
++  test.Run(OpTester::ExpectResult::kExpectSuccess, "", {kDmlExecutionProvider, kOpenVINOExecutionProvider});
+ }
+ 
+ TEST(BitShiftOpTest, RightShiftByMoreThanBitWidth_Uint64) {
