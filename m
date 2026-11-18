From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.jax-tap: skip failing tests
Date: Wed, 18 Nov 2026 14:23:47 +0000
Message-ID: <589937.patch.f50ec34ec565@nixpkgs.nixlore.dev>
In-Reply-To: <589937@nixpkgs.nixlore.dev>
References: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937/commits/f50ec34ec565bff409ff219a17ff46e38e65b04e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118142347.RBIABpCAmnaPoXBMtChp7M8WvLVmIjRD0kD5XTIMlfU@z>

---
 pkgs/development/python-modules/jax-tap/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/jax-tap/default.nix b/pkgs/development/python-modules/jax-tap/default.nix
index 7d8c468f8e4a..8cff9c7eb67c 100644
--- a/pkgs/development/python-modules/jax-tap/default.nix
+++ b/pkgs/development/python-modules/jax-tap/default.nix
@@ -51,6 +51,18 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # 1-ULP float32 drift between tapped and untapped programs since jax 0.12.1 (XLA CPU codegen change)
+    # AssertionError: ... not bitwise identical
+    "test_ashell_cache_hit_new_context"
+    "test_identity_bitwise"
+    "test_jit_composition"
+    "test_m0_bitwise_still_holds"
+    "test_max_depth_0"
+    "test_where_no_match"
+    "test_where_outer_only"
+  ];
+
   meta = {
     description = "Make print-debugging great again";
     homepage = "https://github.com/arcueil/jax-tap";
