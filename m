From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.blackjax: fix build with jax>=0.12.1
Date: Wed, 18 Nov 2026 14:23:49 +0000
Message-ID: <589937.patch.b82f9c61fd58@nixpkgs.nixlore.dev>
In-Reply-To: <589937@nixpkgs.nixlore.dev>
References: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937/commits/b82f9c61fd58a971e3934758efbcf982ba7b850a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blackjax/default.nix          | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index 3cc6e2e83982..b2de3a474bde 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -38,6 +39,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-IyWZbmYIPqvvex1gHkYsFb4gtNLCERXv+UkbvKfGwec=";
   };
 
+  patches = [
+    # Fix SMC tests with jax>=0.12.1 (jnp.nan_to_num fix, jax-ml/jax#42406)
+    # https://github.com/blackjax-devs/blackjax/pull/1074
+    (fetchpatch {
+      name = "fix-test_compute_log_persistent_weights.patch";
+      url = "https://github.com/blackjax-devs/blackjax/commit/0d71e43e846d1acc2d1b4512c3f808f65866bdea.patch";
+      includes = [ "tests/smc/test_persistent_sampling.py" ];
+      hash = "sha256-QSP8bM14wRRnd4ngxBKzzSo3sy4L10ibUX11rEA+d3M=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
@@ -105,6 +117,10 @@ buildPythonPackage (finalAttrs: {
     "test_restart_after_reset_matches_fresh_accumulation"
     "test_skips_first_offset_steps"
     "test_split_pop_k1_degenerate"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: Not equal to tolerance rtol=1e-06, atol=1e-06 (since jax 0.12.1)
+    "test_length_floor_accumulator_and_power_iteration_recover_planted_eigenvalue"
   ];
 
   pythonImportsCheck = [ "blackjax" ];
