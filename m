From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numpyro: 0.22.0 -> 0.23.0
Date: Tue, 22 Dec 2026 23:21:25 +0000
Message-ID: <606202.patch.4e86d7ccb85d@nixpkgs.nixlore.dev>
In-Reply-To: <606202@nixpkgs.nixlore.dev>
References: <606202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606202/commits/4e86d7ccb85d95b93b8fe11a298a635e57ef5e14
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyro-ppl/numpyro/compare/0.22.0...0.23.0

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.23.0
---
 .../python-modules/numpyro/default.nix        | 27 +++----------------
 1 file changed, 3 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index cbc3e1e55574..750aa3634ba1 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "numpyro";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
     repo = "numpyro";
     tag = finalAttrs.version;
-    hash = "sha256-aUd3u/fEMMSTPFyRJgalVTETG561AgJmGhJl2C3lMSw=";
+    hash = "sha256-VAs38WrRnyRAziWruq7YkMB6JzMX9NXXARW+iMeo3ZA=";
   };
 
   build-system = [ setuptools ];
@@ -85,32 +85,11 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Failing with jax>=0.9.0
-    # TypeError: Error interpreting argument to closed_call as a JAX value
-    "test_provenance_call"
-    "test_provenance_closed_call"
-    "test_numpyrooptim_no_double_jit"
-
-    # ValueError: Found unexpected Arrays on value of type <class 'list'> in static attribute 'layers'
-    # of Pytree type '<class 'test_module.test_random_nnx_module_mcmc_sequence_params.<locals>.MLP'>'.
-    # This is an error starting from Flax version 0.12.0.
-    "test_random_nnx_module_mcmc_sequence_param"
-
     # AssertionError, assert GLOBAL["count"] == 4 (assert 5 == 4)
     "test_mcmc_parallel_chain"
 
-    # AssertionError due to tolerance issues
-    "test_bijective_transforms"
-    "test_constrain_fn_two_batch_dims"
+    # Require optional example dependencies and internet access
     "test_cpu"
-    "test_entropy_categorical"
-    "test_gaussian_model"
-    "test_zero_inflated_logits_probs_agree"
-
-    # >       with pytest.warns(UserWarning, match="Hessian of log posterior"):
-    # E       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
-    # E        Emitted warnings: [].
-    "test_laplace_approximation_warning"
 
     # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
     "test_chain"
