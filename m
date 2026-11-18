From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.flax: skip failing tests
Date: Wed, 18 Nov 2026 14:23:48 +0000
Message-ID: <589937.patch.b3f8033aa52f@nixpkgs.nixlore.dev>
In-Reply-To: <589937@nixpkgs.nixlore.dev>
References: <589937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589937/commits/b3f8033aa52f1e5c6c71ed9d604bac2cd64f0f4e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flax/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 6ebc808eca12..8d2c33326ded 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -120,6 +121,11 @@ buildPythonPackage (finalAttrs: {
     "test_shared_modules"
     # AttributeError: 'MLP' object has no attribute 'scope
     "test_transforms"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # 1-ULP mismatch between eager and jitted init since jax 0.12.1
+    # AssertionError: Array([[1.7469548]], dtype=float32) != Array([[1.7469546]], dtype=float32)
+    "test_jit_rng_equivalance"
   ];
 
   passthru = {
