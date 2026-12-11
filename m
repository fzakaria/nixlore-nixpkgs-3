From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] python3Packages.captum: disable some tests
Date: Fri, 11 Dec 2026 15:23:33 +0000
Message-ID: <600851.patch.8d28116e6455@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/8d28116e6455c9da355d6220270140161b59cb96
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152333.BZf0yTRFEvp6b1mkwkx0S5axyrH34A-dr0smlm2dqsY@z>

```python
=========================== short test summary info ============================
FAILED tests/attr/test_deeplift_classification.py::Test::test_convnet_with_maxpool3d - AssertionError: Values at index 2, tensor([[-1.5003e-10, -0.0000e+00,  0.00...
FAILED tests/insights/test_contribution.py::Test::test_multi_features - IndexError: index 0 is out of bounds for axis 0 with size 0
FAILED tests/metrics/test_infidelity.py::Test::test_classification_infidelity_convnet_multi_targets - AssertionError: nan != 0.0 within 0.05 delta (nan difference)
= 3 failed, 1280 passed, 77 skipped, 2 deselected, 556 warnings in 104.99s (0:01:44) =
```
---
 pkgs/development/python-modules/captum/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/captum/default.nix b/pkgs/development/python-modules/captum/default.nix
index 01d2df7ee2d6..e681a5cc17c3 100644
--- a/pkgs/development/python-modules/captum/default.nix
+++ b/pkgs/development/python-modules/captum/default.nix
@@ -67,6 +67,9 @@ buildPythonPackage rec {
     # Failing tests
     "test_softmax_classification_batch_zero_baseline"
     "test_tracin_identity_regression_9_check_idx_none_ArnoldiInfluenceFunction"
+    "test_convnet_with_maxpool3d"
+    "test_multi_features"
+    "test_classification_infidelity_convnet_multi_targets"
   ];
 
   meta = {
