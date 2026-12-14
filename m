From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchaudio: fix tests
Date: Mon, 14 Dec 2026 14:01:54 +0000
Message-ID: <602334.patch.56a78ac87561@nixpkgs.nixlore.dev>
In-Reply-To: <602334@nixpkgs.nixlore.dev>
References: <602334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602334/commits/56a78ac87561596da3d44689f50dd9b9bb60224f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchaudio/default.nix     | 41 ++++++-------------
 ...orchscript-ignore-input-grad-buffers.patch | 38 +++++++++++++++++
 2 files changed, 51 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/torchaudio/torchscript-ignore-input-grad-buffers.patch

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 5c841175859c..f79b1b4f23d8 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -48,6 +48,14 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
     hash = "sha256-LAjAxHA1P5ZLI6SB8NeOW/8grkIwZa/O6nt1FQMkPHA=";
   };
 
+  patches = [
+    # torch>=2.15 annotates `FunctionCtx.input_grad_buffers` with `tuple[Tensor | None, ...]`,
+    # which TorchScript cannot parse when scripting `autograd.Function` subclasses:
+    # RuntimeError: Expression of type dots cannot be used in a type expression
+    # Upstream torch fix was dropped: https://github.com/pytorch/pytorch/pull/205575
+    ./torchscript-ignore-input-grad-buffers.patch
+  ];
+
   env = {
     # CTC seems to be missing no matter what. No obvious flag to force its compilation.
     TORCHAUDIO_TEST_ALLOW_SKIP_IF_NO_CTC_DECODER = 1;
@@ -119,34 +127,6 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   disabledTestPaths = [
     # Require internet access
     "test/integration_tests"
-
-    # torch>=2.15 annotates `FunctionCtx.input_grad_buffers` with `tuple[Tensor | None, ...]`,
-    # which TorchScript cannot parse when scripting filters built on `autograd.Function`:
-    # RuntimeError: Expression of type dots cannot be used in a type expression
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_allpass"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_band_with_noise"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_band_without_noise"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bandpass_with_csg"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bandpass_without_csg"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bandreject"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_bass"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_deemph"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_deemphasis"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_equalizer"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_filtfilt"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_highpass"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_lfilter"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_lowpass"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_measure_loudness"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_perf_biquad_filtering"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_riaa"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_rnnt_loss"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat32::test_treble"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat64::test_deemphasis"
-    "test/torchaudio_unittest/functional/torchscript_consistency_cpu_test.py::TestFunctionalFloat64::test_filtfilt"
-    "test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat32::test_deemphasis"
-    "test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat32::test_rnnt_loss"
-    "test/torchaudio_unittest/transforms/torchscript_consistency_cpu_test.py::TestTransformsFloat64::test_deemphasis"
   ];
 
   disabledTests = [
@@ -194,6 +174,11 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       TORCHAUDIO_TEST_ALLOW_SKIP_IF_NO_CUCTC_DECODER = 0;
       TORCHAUDIO_TEST_ALLOW_SKIP_IF_NO_CUDA = 0;
     };
+
+    disabledTests = old.disabledTests or [ ] ++ [
+      # RuntimeError: probability tensor contains either `inf`, `nan` or element < 0
+      "TestWaveRNN and test_torchscript_infer"
+    ];
   });
 
   meta = {
diff --git a/pkgs/development/python-modules/torchaudio/torchscript-ignore-input-grad-buffers.patch b/pkgs/development/python-modules/torchaudio/torchscript-ignore-input-grad-buffers.patch
new file mode 100644
index 000000000000..2383746708af
--- /dev/null
+++ b/pkgs/development/python-modules/torchaudio/torchscript-ignore-input-grad-buffers.patch
@@ -0,0 +1,38 @@
+diff --git a/src/torchaudio/functional/filtering.py b/src/torchaudio/functional/filtering.py
+index d4b9f19e..ca43c680 100644
+--- a/src/torchaudio/functional/filtering.py
++++ b/src/torchaudio/functional/filtering.py
+@@ -939,6 +939,9 @@ else:
+ 
+ 
+ class DifferentiableFIR(torch.autograd.Function):
++    # Not TorchScript-compatible (`tuple[Tensor | None, ...]` in torch>=2.15)
++    __jit_unused_properties__ = ["input_grad_buffers"]
++
+     @staticmethod
+     def forward(ctx, waveform, b_coeffs):
+         n_order = b_coeffs.size(1)
+@@ -981,6 +984,9 @@ class DifferentiableFIR(torch.autograd.Function):
+ 
+ 
+ class DifferentiableIIR(torch.autograd.Function):
++    # Not TorchScript-compatible (`tuple[Tensor | None, ...]` in torch>=2.15)
++    __jit_unused_properties__ = ["input_grad_buffers"]
++
+     @staticmethod
+     def forward(ctx, waveform, a_coeffs_normalized):
+         n_batch, n_channel, n_sample = waveform.shape
+diff --git a/src/torchaudio/functional/functional.py b/src/torchaudio/functional/functional.py
+index 75bd6c57..ddfae377 100644
+--- a/src/torchaudio/functional/functional.py
++++ b/src/torchaudio/functional/functional.py
+@@ -1720,6 +1720,9 @@ def _fix_waveform_shape(
+ 
+ 
+ class RnntLoss(torch.autograd.Function):
++    # Not TorchScript-compatible (`tuple[Tensor | None, ...]` in torch>=2.15)
++    __jit_unused_properties__ = ["input_grad_buffers"]
++
+     @staticmethod
+     def forward(ctx, *args):
+         output, saved = torch.ops.torchaudio.rnnt_loss_forward(*args)
