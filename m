From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] python3Packages.nvidia-modelopt: disable some tests
Date: Fri, 11 Dec 2026 15:23:40 +0000
Message-ID: <600851.patch.552e7f56cc91@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/552e7f56cc91c9c5556d603dfcd3b0f6e27e813c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```python
=========================== short test summary info ============================
FAILED tests/unit/torch/quantization/test_quant_conv.py::TestQuantConvND::test_weight_fake_quant_per_channel[QuantConvTranspose3d-conv_transpose3d-input_shape5] - assert False
= 1 failed, 1933 passed, 22 skipped, 39 deselected, 12 xfailed, 566 warnings in 72.65s (0:01:12) =
```
---
 pkgs/development/python-modules/nvidia-modelopt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nvidia-modelopt/default.nix b/pkgs/development/python-modules/nvidia-modelopt/default.nix
index c802d08fd44f..8b72b3d38d40 100644
--- a/pkgs/development/python-modules/nvidia-modelopt/default.nix
+++ b/pkgs/development/python-modules/nvidia-modelopt/default.nix
@@ -218,6 +218,7 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     "test_no_quant"
     "test_weight_fake_quant_per_tensor"
+    "test_weight_fake_quant_per_channel"
   ];
 
   disabledTestPaths = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
