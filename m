From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] onnxruntime: fix tests with OpenVINO 2026.5
Date: Sat, 19 Dec 2026 09:47:48 +0000
Message-ID: <604585.patch.910cb7139d24@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585/commits/910cb7139d24cce5ca5b07127d4397999a66853c
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (claude-fable-5-2, gpt-6.2-astra, gemini-4-neon)
---
 .../openvino-ep-bind-empty-inputs.patch       | 13 +++++++++++++
 pkgs/by-name/on/onnxruntime/package.nix       | 19 ++++++++++++++++++-
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch

diff --git a/pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch b/pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch
new file mode 100644
index 000000000000..c018a891ec87
--- /dev/null
+++ b/pkgs/by-name/on/onnxruntime/openvino-ep-bind-empty-inputs.patch
@@ -0,0 +1,13 @@
+--- a/onnxruntime/core/providers/openvino/ov_interface.h
++++ b/onnxruntime/core/providers/openvino/ov_interface.h
+@@ -123,7 +123,9 @@
+         !cached_binding.tensor_ptr ||
+         cached_binding.tensor_ptr->get_shape() != shape) {
+       cached_binding.tensor_ptr.reset();
+-      auto ov_tensor = std::make_shared<ov::Tensor>(type, shape, const_cast<void*>(ort_ptr));
++      auto ov_tensor = (!ort_ptr && ov::shape_size(shape) == 0)
++                           ? std::make_shared<ov::Tensor>(type, shape)
++                           : std::make_shared<ov::Tensor>(type, shape, const_cast<void*>(ort_ptr));
+       ovInfReq.set_tensor(name, *ov_tensor);
+       cached_binding = {std::move(ov_tensor), ort_ptr};
+     }
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 28c3e21cc775..277f6398494a 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -109,6 +109,16 @@ let
   };
 
   isCudaJetson = cudaSupport && cudaPackages.flags.isJetsonBuild;
+
+  disabledTests =
+    lib.optionals effectiveStdenv.hostPlatform.isMusl [
+      "ContribOpTest.StringNormalizer*"
+    ]
+    ++ lib.optionals openvinoSupport [
+      # OpenVINO 2026.5 CPU plugin miscomputes uint32 Divide for divisors >= 2^31
+      # https://github.com/openvinotoolkit/openvino/issues/41343
+      "BitShiftOpTest.RightShiftByBitWidth_Uint32"
+    ];
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "onnxruntime";
@@ -132,6 +142,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     # Patch adapted from https://gitlab.alpinelinux.org/alpine/aports/-/raw/462dfe0eb4b66948fe48de44545cc22bb64fdf9f/community/onnxruntime/0001-Remove-MATH_NO_EXCEPT-macro.patch
     ./remove-MATH_NO_EXCEPT-macro.patch
   ]
+  ++ lib.optionals openvinoSupport [
+    # Allocate an empty ov::Tensor when ORT binds nullptr for zero-element inputs
+    # https://github.com/microsoft/onnxruntime/issues/34725
+    ./openvino-ep-bind-empty-inputs.patch
+  ]
   ++ lib.optionals cudaSupport [
     # Drop the orphaned ShardedMoE CUDA contrib op, whose ft_moe backend was removed upstream
     # Fix submitted upstream: https://github.com/microsoft/onnxruntime/pull/31139
@@ -374,7 +389,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     }
     // lib.optionalAttrs effectiveStdenv.hostPlatform.isMusl {
       NIX_CFLAGS_COMPILE = "-DFLATBUFFERS_LOCALE_INDEPENDENT=0";
-      GTEST_FILTER = "*:-ContribOpTest.StringNormalizer*";
+    }
+    // lib.optionalAttrs (disabledTests != [ ]) {
+      GTEST_FILTER = "*:-${lib.concatStringsSep ":" disabledTests}";
     };
 
   doCheck =
