From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wgpu: 0.32.0 -> 0.33.0
Date: Fri, 25 Dec 2026 16:14:46 +0000
Message-ID: <607278.patch.6b33b1080141@nixpkgs.nixlore.dev>
In-Reply-To: <607278@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278/commits/6b33b1080141e721fc0884b315c06f1c62a3c512
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygfx/wgpu-py/compare/v0.32.0...v0.33.0

Changelog: https://github.com/pygfx/wgpu-py/blob/v0.33.0/CHANGELOG.md
---
 .../python-modules/wgpu/default.nix           | 51 +++++++++++--------
 1 file changed, 30 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu/default.nix b/pkgs/development/python-modules/wgpu/default.nix
index cf1bb998a6c5..72fdd1a57c09 100644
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
@@ -117,22 +126,22 @@ buildPythonPackage (finalAttrs: {
     trio
   ];
 
-  # Tests break in Linux CI due to wgpu being unable to find any adapters.
-  # Ordinarily, this would be fixed in an approach similar to `pkgs/by-name/wg/wgpu-native/examples.nix`'s
-  # usage of `runtimeInputs` and `makeWrapperArgs`.
-  # Unfortunately, as this is a Python module without a `mainProgram`, `makeWrapperArgs` will not apply here,
-  # as there is no "script" to wrap.
-  doCheck = stdenv.hostPlatform.isDarwin;
+  doCheck = true;
 
-  installCheckPhase = ''
-    runHook preInstallCheck
+  installCheckPhase =
+    # The remaining tests and examples require a graphics adapter, unavailable on CI builders.
+    ''
+      runHook preInstallCheck
 
-    pytest tests -k "not test_render_timestamps_inside_encoder"
-    pytest examples
-    pytest tests_mem
+      pytest \
+        tests/test_api.py \
+        tests/test_async.py \
+        tests/test_diagnostics.py \
+        tests/test_util_core.py \
+        tests/test_wgpu_native_poller.py
 
-    runHook postInstallCheck
-  '';
+      runHook postInstallCheck
+    '';
 
   passthru.tests.version = testers.testVersion {
     package = wgpu;
