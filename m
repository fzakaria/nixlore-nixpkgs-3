From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rendercanvas: 2.7.2 -> 3.1.2
Date: Fri, 25 Dec 2026 16:14:45 +0000
Message-ID: <607278.patch.4d14ab83a718@nixpkgs.nixlore.dev>
In-Reply-To: <607278@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278/commits/4d14ab83a7184593ad8ffd3376da2b635f85703a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygfx/rendercanvas/compare/v2.7.2...v3.1.2

Changelog: https://github.com/pygfx/rendercanvas/releases/tag/v3.1.2
---
 .../python-modules/rendercanvas/default.nix   | 48 +++++++++----------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index d048419cbee9..484cb46d2439 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
 
@@ -9,27 +10,30 @@
   # dependencies
   numpy,
 
-  # nativeCheckInputs
+  # tests
   pytestCheckHook,
   imageio,
   glfw,
   trio,
   wgpu,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rendercanvas";
-  version = "2.7.2";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
-    tag = "v${version}";
-    hash = "sha256-ht9oFB1pQu+NGQ7CIE+5iWM6NSd8gpgrSgeclGDZJDs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HebP5V5wXQK3laWOQtdgatRA+JJH3XlDOBBgJhTZSL0=";
   };
 
   postPatch = ''
-    rm -r rendercanvas/__pyinstaller
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'flit_core >=3.2,<4' \
+        'flit_core >=3.2'
   '';
 
   env = {
@@ -41,6 +45,8 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
+  pythonImportsCheck = [ "rendercanvas" ];
+
   nativeCheckInputs = [
     pytestCheckHook
     glfw
@@ -51,33 +57,27 @@ buildPythonPackage rec {
     (wgpu.overrideAttrs { doInstallCheck = false; })
   ];
 
-  disabledTests = [
-    # flaky timing and / or interrupt based tests
-    "test_offscreen_event_loop"
-    "test_call_later_thread"
-
-    # AssertionError
-    "test_that_we_are_on_lavapipe"
+  # rendercanvas/__pyinstaller - ModuleNotFoundError: No module named 'PyInstaller'
+  preCheck = ''
+    rm -r rendercanvas/__pyinstaller
+  '';
 
-    # assert ('jpeg' in 'image/png')
+  disabledTests = [
+    # Require simplejpeg, which is not packaged in nixpkgs
     "test_encode_array"
-
-    # encode_jpeg() needs simplejpeg but it is not installed.
     "test_encode_jpeg"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # AssertionError: assert is_lavapipe
+    "test_that_we_are_on_lavapipe"
   ];
-  disabledTestPaths = [
-    "tests/test_loop.py"
-    "tests/test_scheduling.py"
-  ];
-
-  pythonImportsCheck = [ "rendercanvas" ];
 
   meta = {
     description = "One canvas API, multiple backends";
     homepage = "https://github.com/pygfx/rendercanvas";
-    changelog = "https://github.com/pygfx/rendercanvas/releases/tag/${src.tag}";
+    changelog = "https://github.com/pygfx/rendercanvas/releases/tag/${finalAttrs.src.tag}";
     platforms = lib.platforms.all;
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.bengsparks ];
   };
-}
+})
