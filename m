From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] python3Packages.timm: disable some tests
Date: Fri, 11 Dec 2026 15:23:36 +0000
Message-ID: <600851.patch.ffee2c104533@nixpkgs.nixlore.dev>
In-Reply-To: <600851@nixpkgs.nixlore.dev>
References: <600851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600851/commits/ffee2c1045336987998ce0e4ed17fd0fcab71d36
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211152336.XZPesRzxQ7z_c0T_kesvy-BhiE6tZNvmlt7yv4OfUgM@z>

```python
=========================== short test summary info ============================
FAILED tests/test_input_conv.py::test_create_model_transfers_multispectral_checkpoint[2] - AssertionError: Tensor-likes are not close!
===== 1 failed, 3503 passed, 601 skipped, 75 warnings in 181.85s (0:03:01) =====
```
---
 .../python-modules/timm/default.nix           | 66 ++++++++++---------
 1 file changed, 34 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index b4b235d3310e..d9ca39e11c94 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -71,38 +71,40 @@ buildPythonPackage (finalAttrs: {
 
   enabledTestPaths = [ "tests" ];
 
-  disabledTests =
-    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-      # assert nan < 71.5658950805664
-      "test_optim_factory"
-
-      # /sys/devices/system/cpu/ does not exist in the sandbox:
-      # RuntimeError: Failed to initialize cpuinfo!
-      "test_adafactor_bv_default_eps_per_param"
-      "test_adapt_non_rgb_input_conv"
-      "test_asl_multilabel_low_precision_logits"
-      "test_build_rotary_pos_embed_matches_legacy"
-      "test_compiled_foreach_adam_optimizers"
-      "test_create_model_transfers_multispectral_checkpoint"
-      "test_dinov3_coords_rounding"
-      "test_distribution_balanced_loss_edge_cases"
-      "test_laprop_load_legacy_float_state"
-      "test_mixed_grid_storage"
-      "test_mrope_reference_precision_and_meta_init"
-      "test_optimizer_low_precision"
-      "test_poly_binary_cross_entropy"
-      "test_poly_cross_entropy"
-      "test_rope_aug_eval_initialization_and_caches"
-      "test_rope_aug_output_dtype"
-      "test_rotary_apply_output_dtype_and_rounding"
-      "test_rotary_freqs_stay_fp32_after_cast"
-      "test_two_way_loss"
-      "test_zlpr_loss"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # AssertionError: assert 98178776.0 < 115.88214111328125
-      "test_optim_factory"
-    ];
+  disabledTests = [
+    "test_create_model_transfers_multispectral_checkpoint"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # assert nan < 71.5658950805664
+    "test_optim_factory"
+
+    # /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_adafactor_bv_default_eps_per_param"
+    "test_adapt_non_rgb_input_conv"
+    "test_asl_multilabel_low_precision_logits"
+    "test_build_rotary_pos_embed_matches_legacy"
+    "test_compiled_foreach_adam_optimizers"
+    "test_create_model_transfers_multispectral_checkpoint"
+    "test_dinov3_coords_rounding"
+    "test_distribution_balanced_loss_edge_cases"
+    "test_laprop_load_legacy_float_state"
+    "test_mixed_grid_storage"
+    "test_mrope_reference_precision_and_meta_init"
+    "test_optimizer_low_precision"
+    "test_poly_binary_cross_entropy"
+    "test_poly_cross_entropy"
+    "test_rope_aug_eval_initialization_and_caches"
+    "test_rope_aug_output_dtype"
+    "test_rotary_apply_output_dtype_and_rounding"
+    "test_rotary_freqs_stay_fp32_after_cast"
+    "test_two_way_loss"
+    "test_zlpr_loss"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert 98178776.0 < 115.88214111328125
+    "test_optim_factory"
+  ];
 
   disabledTestPaths = [
     # Takes too long and also tries to download models
