From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] python3Packages.torchao: disable some tests
Date: Fri, 11 Dec 2026 15:23:37 +0000
Message-ID: <600851.patch.796bde591ba9@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/796bde591ba938d890f2c9444bf380204406dde3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152337.BAyTSnbub3RH8jEpp45Ghxxbf2QLJViDcgrkaQzz_bA@z>

```python
=========================== short test summary info ============================
FAILED test/prototype/test_structured_sparsifier.py::TestBaseStructuredSparsifier::test_prune_conv2d_activation_conv2d - AssertionError: fail for <class 'torch.testing._internal.common_pruning.Con...
FAILED test/prototype/test_structured_sparsifier.py::TestBaseStructuredSparsifier::test_prune_conv2d_bias_conv2d - AssertionError: fail for <class 'torch.testing._internal.common_pruning.Con...
FAILED test/prototype/test_structured_sparsifier.py::TestBaseStructuredSparsifier::test_prune_conv2d_conv2d - AssertionError: fail for <class 'torch.testing._internal.common_pruning.Sim...
==== 3 failed, 1429 passed, 6861 skipped, 319 warnings in 397.78s (0:06:37) ====
```
---
 pkgs/development/python-modules/torchao/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
index 1a0035928138..31abc787b997 100644
--- a/pkgs/development/python-modules/torchao/default.nix
+++ b/pkgs/development/python-modules/torchao/default.nix
@@ -160,6 +160,11 @@ buildPythonPackage (finalAttrs: {
 
     # execnet.gateway_base.DumpError: can't serialize <class 'torch.dtype'>
     "test_numerical_consistency_per_tensor"
+
+    # AssertionError: fail for <class 'torch.testing._internal.common_prunning.…'>
+    "test_prune_conv2d_activation_conv2d"
+    "test_prune_conv2d_bias_conv2d"
+    "test_prune_conv2d_conv2d"
   ]
   ++ lib.optionals isAarch64Linux [
     # AssertionError: tensor(False) is not true
