From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.flowjax: 18.0.0 -> 19.2.1
Date: Mon, 28 Dec 2026 00:55:25 +0000
Message-ID: <608285.patch.0bb0b2f7e5f1@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/0bb0b2f7e5f166895d7731e08b064afd3bff7487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielward27/flowjax/compare/v18.0.0...v19.2.1

Changelog: https://github.com/danielward27/flowjax/releases/tag/v19.2.1
---
 pkgs/development/python-modules/flowjax/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flowjax/default.nix b/pkgs/development/python-modules/flowjax/default.nix
index b7d66bd711a6..d02776b68932 100644
--- a/pkgs/development/python-modules/flowjax/default.nix
+++ b/pkgs/development/python-modules/flowjax/default.nix
@@ -10,6 +10,7 @@
   equinox,
   jax,
   jaxtyping,
+  lineax,
   optax,
   paramax,
   tqdm,
@@ -18,19 +19,19 @@
   beartype,
   numpyro,
   pytest-xdist,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "flowjax";
-  version = "18.0.0";
+  version = "19.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danielward27";
     repo = "flowjax";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c7KuU5SQe3NIkcYCRHJXk2dkAWUXp6l37nci5qX1s38=";
+    hash = "sha256-9i6MTDi2Iu1RIsFJWnR8xptXWKWn4cPiDh9FUfrY3uA=";
   };
 
   build-system = [
@@ -41,6 +42,7 @@ buildPythonPackage (finalAttrs: {
     equinox
     jax
     jaxtyping
+    lineax
     optax
     paramax
     tqdm
@@ -52,7 +54,9 @@ buildPythonPackage (finalAttrs: {
     beartype
     numpyro
     pytest-xdist
-    pytestCheckHook
+    # pytest 9.2 breaks pytest.approx with JAX arrays
+    # https://github.com/pytest-dev/pytest/issues/15284
+    pytest9_1CheckHook
   ];
 
   meta = {
