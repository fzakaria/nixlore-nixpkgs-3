From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oryx: fix build
Date: Sun, 20 Dec 2026 17:08:46 +0000
Message-ID: <605125.patch.6a7dd55a09e6@nixpkgs.nixlore.dev>
In-Reply-To: <605125@nixpkgs.nixlore.dev>
References: <605125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605125/commits/6a7dd55a09e6d518992a7364ee996de801796e34
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Mistral 5 Flash (Nemochonk)
---
 .../python-modules/oryx/default.nix           | 93 +++++++------------
 .../oryx/jax-0.12-while-debug-info.patch      | 16 ++++
 2 files changed, 47 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/python-modules/oryx/jax-0.12-while-debug-info.patch

diff --git a/pkgs/development/python-modules/oryx/default.nix b/pkgs/development/python-modules/oryx/default.nix
index 07f0302104df..fdfb25106c78 100644
--- a/pkgs/development/python-modules/oryx/default.nix
+++ b/pkgs/development/python-modules/oryx/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   poetry-core,
@@ -16,17 +16,23 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "oryx";
-  version = "0.2.9";
+  version = "0.2.9-unstable-2026-10-14";
   pyproject = true;
 
-  # No more tags on GitHub. See https://github.com/jax-ml/oryx/issues/95
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HlKUnguTNfs7gSqIJ0n2EjjLXPUgtI2JsQM70wKMeXs=";
+  src = fetchFromGitHub {
+    owner = "jax-ml";
+    repo = "oryx";
+    rev = "3684ad8419aa01c3517c16d12b5df3da8b6dc42a";
+    hash = "sha256-yK42sEeuK2jfQqhoFMAGQPNcOAgPlUlvrJW0Bw5FlNI=";
   };
 
+  patches = [
+    # JAX 0.12 validates argument names after the while-loop carry is extended.
+    ./jax-0.12-while-debug-info.patch
+  ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
@@ -42,40 +48,28 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  preCheck = ''
+    export XLA_FLAGS="--xla_force_host_platform_device_count=2 ''${XLA_FLAGS:-}"
+  '';
+
   disabledTests = [
-    # ValueError: Number of devices 1 must equal the product of mesh_shape (1, 2)
-    "test_plant"
-    "test_plant_before_shmap"
-    "test_plant_inside_shmap_fails"
-    "test_reap"
-    "test_reap_before_shmap"
-    "test_reap_inside_shmap_fails"
+    # NameError: unbound axis name: foo
+    "test_plate_produces_independent_samples"
+
+    # TypeError: _dot_general_shape_rule() missing 1 required keyword-only argument: 'out_sharding'
+    "test_can_rewrite_dot_to_einsum"
+    "test_can_rewrite_nested_expression_into_single_einsum"
 
     # ValueError: Variable has already been reaped
     "test_call_list"
     "test_call_tuple"
-    "test_dense_combinator"
-    "test_dense_function"
-    "test_dense_imperative"
+
+    # TypeError: unhashable type: 'jaxlib._jax.ArrayImpl'
     "test_function_in_combinator_in_function"
-    "test_grad_of_function_with_literal"
-    "test_grad_of_shared_layer"
-    "test_grad_of_stateful_function"
-    "test_kwargs_rng"
-    "test_kwargs_training"
-    "test_kwargs_training_rng"
-    "test_reshape_call"
-    "test_scale_by_adam_should_scale_by_adam"
-    "test_scale_by_schedule_should_update_scale"
-    "test_scale_by_stddev_should_scale_by_stddev"
-    "test_trace_should_keep_track_of_momentum_with_nesterov"
-
-    # NotImplementedError: No registered inverse for `split`
-    "test_inverse_of_split"
-
-    # jax.errors.UnexpectedTracerError: Encountered an unexpected tracer
-    "test_can_plant_into_jvp_of_custom_jvp_function_unimplemented"
-    "test_forward_Scale"
+
+    # AttributeError: 'float' object has no attribute 'shape'
+    "test_add_noise_should_add_noise"
+    "test_apply_every_should_delay_updates"
 
     # ValueError: No variable declared for assign: update_1
     "test_optimizer_adam"
@@ -84,38 +78,13 @@ buildPythonPackage rec {
     "test_optimizer_sgd"
     "test_optimizer_sgd_with_momentum"
     "test_optimizer_sgd_with_nesterov_momentum"
-
-    # AssertionError
-    # ACTUAL: array(-2.337877, dtype=float32)
-    # DESIRED: array(0., dtype=float32)
-    "test_can_map_over_batches_with_vmap_and_reduce_to_scalar_log_prob"
-    "test_vmapping_distribution_reduces_to_scalar_log_prob"
-
-    # TypeError: _dot_general_shape_rule() missing 1 required keyword-only argument: 'out_sharding'
-    "test_can_rewrite_dot_to_einsu"
-
-    # AttributeError: 'float' object has no attribute 'shape'
-    "test_add_noise_should_add_noise"
-    "test_apply_every_should_delay_updates"
-
-    # TypeError: Error interpreting argument to functools.partial(...) as an abstract array
-    "test_can_rewrite_nested_expression_into_single_einsum"
-  ];
-
-  disabledTestPaths = [
-    # ValueError: Variable has already been reaped
-    "oryx/experimental/nn/normalization_test.py"
-    "oryx/experimental/nn/pooling_test.py"
   ];
 
   meta = {
     description = "Library for probabilistic programming and deep learning built on top of Jax";
     homepage = "https://github.com/jax-ml/oryx";
-    changelog = "https://github.com/jax-ml/oryx/releases/tag/v${version}";
+    changelog = "https://github.com/jax-ml/oryx/commits/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    # oryx seems to be incompatible with jax 0.5.1
-    # 237 additional test failures are resulting from the jax bump.
-    broken = true;
   };
-}
+})
diff --git a/pkgs/development/python-modules/oryx/jax-0.12-while-debug-info.patch b/pkgs/development/python-modules/oryx/jax-0.12-while-debug-info.patch
new file mode 100644
index 000000000000..04947996302b
--- /dev/null
+++ b/pkgs/development/python-modules/oryx/jax-0.12-while-debug-info.patch
@@ -0,0 +1,16 @@
+diff --git a/oryx/core/interpreters/harvest.py b/oryx/core/interpreters/harvest.py
+--- a/oryx/core/interpreters/harvest.py
++++ b/oryx/core/interpreters/harvest.py
+@@ -1074,10 +1074,10 @@
+   )
+   new_cond_jaxpr, cond_consts, _ = _initial_style_jaxpr(
+       new_cond, new_in_tree, tuple(new_in_avals),  # pyrefly: ignore[bad-argument-type]
+-      cond_jaxpr.jaxpr.debug_info)
++      cond_jaxpr.jaxpr.debug_info.with_unknown_names())
+   new_body_jaxpr, body_consts, out_tree = _initial_style_jaxpr(
+       new_body, new_in_tree, tuple(new_in_avals),  # pyrefly: ignore[bad-argument-type]
+-      body_jaxpr.jaxpr.debug_info)
++      body_jaxpr.jaxpr.debug_info.with_unknown_names())
+   with jax_core.set_current_trace(trace):
+     dummy_reap_vals = tree_util.tree_map(lambda x: jnp.zeros(x.shape, x.dtype),
+                                          (reap_avals, cond_avals))
