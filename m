From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wgpu: 0.32.0 -> 0.33.0
Date: Fri, 25 Dec 2026 16:14:46 +0000
Message-ID: <607278.patch.536131476164@nixpkgs.nixlore.dev>
In-Reply-To: <607278@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278/commits/53613147616418191088ea6258633df929cdcc45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygfx/wgpu-py/compare/v0.32.0...v0.33.0

Changelog: https://github.com/pygfx/wgpu-py/blob/v0.33.0/CHANGELOG.md
---
 .../python-modules/wgpu/default.nix           | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu/default.nix b/pkgs/development/python-modules/wgpu/default.nix
index cf1bb998a6c5..6db3ebe3cd09 100644
--- a/pkgs/development/python-modules/wgpu/default.nix
+++ b/pkgs/development/python-modules/wgpu/default.nix
@@ -39,14 +39,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "wgpu";
-  version = "0.32.0";
+  version = "0.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "wgpu-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YkzZ0ZTq+zJfCctRn9WtoBI6l36uPnMlc/wc+OSJ8jQ=";
+    hash = "sha256-IP4PBv1r+oIydZUuW+Nkhka8eq+NVhk7xyECZM5FpZE=";
   };
 
   postPatch =
@@ -55,9 +55,15 @@ buildPythonPackage (finalAttrs: {
     # remove an extra dependency.
     ''
       substituteInPlace pyproject.toml \
-        --replace-fail 'requires = ["requests", "hatchling"]' 'requires = ["hatchling"]' \
-        --replace-fail '[tool.hatch.build.targets.wheel.hooks.custom]' "" \
-        --replace-fail 'path = "tools/hatch_build.py"' ""
+        --replace-fail \
+          'requires = ["requests", "hatchling"]' \
+          'requires = ["hatchling"]' \
+        --replace-fail \
+          '[tool.hatch.build.targets.wheel.hooks.custom]' \
+          "" \
+        --replace-fail \
+          'path = "tools/hatch_build.py"' \
+          ""
     ''
     # Skip the compute_textures example during testing, as it uses `imageio` to
     # retrieve an image of an astronaut, which touches the network.
@@ -65,7 +71,9 @@ buildPythonPackage (finalAttrs: {
     # as they depend on imgui_bundle which has not been packaged for nixpkgs.
     + ''
       substituteInPlace examples/{compute_textures.py,imgui_backend_sea.py,imgui_basic_example.py} \
-        --replace-fail 'import wgpu' 'import wgpu # run_example = false'
+        --replace-fail \
+          'import wgpu' \
+          'import wgpu # run_example = false'
     '';
 
   # wgpu-py expects to have an appropriately named wgpu-native library in wgpu/resources
@@ -76,6 +84,9 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  pythonRemoveDeps = [
+    "requests"
+  ];
   dependencies =
     # Runtime dependencies
     [
@@ -100,8 +111,6 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  pythonRemoveDeps = [ "requests" ];
-
   pythonImportsCheck = [ "wgpu" ];
 
   nativeCheckInputs = [
