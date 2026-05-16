From: "Nana Abeka Otoo" <82911284+naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.prosemble: 2.4.0 -> 2.5.0
Date: Sat, 16 May 2026 12:53:21 +0000
Message-ID: <520903.patch.b53642e94670@nixpkgs.nixlore.dev>
In-Reply-To: <520903@nixpkgs.nixlore.dev>
References: <520903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520903/commits/b53642e94670dac93ed71a71a4d11818028f777c
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260516125321.RORQb5TgCgwXLFBOyYuwW0rBUsClK6DuoXGCf-2m7rE@z>

Changelog: https://github.com/naotoo1/prosemble/releases/tag/v2.5.0
---
 .../python-modules/prosemble/default.nix      | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/prosemble/default.nix b/pkgs/development/python-modules/prosemble/default.nix
index d17f3502516c..96a8515aa1a5 100644
--- a/pkgs/development/python-modules/prosemble/default.nix
+++ b/pkgs/development/python-modules/prosemble/default.nix
@@ -9,7 +9,6 @@
   numpy,
   scikit-learn,
   matplotlib,
-  # Optional (JAX)
   jax,
   jaxlib,
   chex,
@@ -20,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prosemble";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "naotoo1";
     repo = "prosemble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mZ5I4OWatAbE0/fVUefT47NsRnBgonvPUF5oyeV2Dfg=";
+    hash = "sha256-Y/poU2k89Qkw3G1CyGpX1D+O8MeBrs8Afp2J/3ym9y8=";
   };
 
   build-system = [
@@ -39,6 +38,10 @@ buildPythonPackage (finalAttrs: {
     numpy
     scikit-learn
     matplotlib
+    jax
+    jaxlib
+    chex
+    optax
   ];
 
   optional-dependencies = {
@@ -50,18 +53,7 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    jax
-    jaxlib
-    chex
-    optax
-  ];
-
-  disabledTestPaths = [
-    # Requires geomstats which is not packaged
-    "tests/test_riemannian_neural_gas.py"
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [
     "prosemble"
