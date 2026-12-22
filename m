From: "abkein" <rickbatra0z@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.onnxruntime: include MIGraphX execution provider in Python builds
Date: Tue, 22 Dec 2026 03:20:43 +0000
Message-ID: <605832.patch.c3651a627a4b@nixpkgs.nixlore.dev>
In-Reply-To: <605832@nixpkgs.nixlore.dev>
References: <605832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605832/commits/c3651a627a4be1477bb8b610f008d0be11dc347e
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setup.py` only bundles MIGraphX with `--use_migraphx`, which renames the distribution to `onnxruntime-migraphx`. Keep the `onnxruntime` name and expose the matching native provider next to the Python bindings for dlopen.

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../python-modules/onnxruntime/default.nix    | 33 +++++++++++++++++--
 1 file changed, 31 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 11e27dd954b8..2163caf77e1d 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   stdenv,
+  runCommand,
+  python,
   buildPythonPackage,
   onnxruntime,
   autoPatchelfHook,
@@ -29,7 +31,7 @@
 # protobuf, you can add it to your Python env, but be aware
 # the version likely mismatches with what is used here.
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (onnxruntime) pname version;
   format = "wheel";
   src = onnxruntime.dist;
@@ -98,6 +100,14 @@ buildPythonPackage {
     packaging
   ];
 
+  # setup.py only bundles MIGraphX with --use_migraphx, which renames the
+  # distribution to onnxruntime-migraphx. Keep the onnxruntime name and expose
+  # the matching native provider next to the Python bindings for dlopen.
+  postFixup = lib.optionalString onnxruntime.rocmSupport ''
+    ln -s ${lib.getLib onnxruntime}/lib/libonnxruntime_providers_migraphx.so \
+      "$out/${python.sitePackages}/onnxruntime/capi/"
+  '';
+
   # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
   # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
   #
@@ -112,5 +122,24 @@ buildPythonPackage {
   # src is onnxruntime.dist: the top-level onnxruntime package is updated instead
   passthru.updateScript = null;
 
+  passthru.tests = lib.optionalAttrs onnxruntime.rocmSupport {
+    migraphx =
+      runCommand "onnxruntime-load-migraphx"
+        {
+          nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+        }
+        ''
+          python - <<'PY'
+          import ctypes
+          from pathlib import Path
+          import onnxruntime
+
+          assert "MIGraphXExecutionProvider" in onnxruntime.get_available_providers()
+          ctypes.CDLL(Path(onnxruntime.__file__).parent / "capi/libonnxruntime_providers_migraphx.so")
+          PY
+          touch "$out"
+        '';
+  };
+
   meta = onnxruntime.meta;
-}
+})
