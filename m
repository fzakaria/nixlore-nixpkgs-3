From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxruntime: link MIGraphX provider when rocmSupport is enabled
Date: Sat, 19 Dec 2026 23:13:56 +0000
Message-ID: <604846.patch.630a7f2af295@nixpkgs.nixlore.dev>
In-Reply-To: <604846@nixpkgs.nixlore.dev>
References: <604846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604846/commits/630a7f2af2954f92abdefde0b856a78cf0c51600
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When onnxruntime is built with rocmSupport = true, CMake builds libonnxruntime_providers_migraphx.so into $out/lib and onnxruntime_pybind11_state.so advertises MIGraphXExecutionProvider, but setup.py bdist_wheel omits that provider library unless --use_migraphx is passed (which also renames the wheel to onnxruntime-migraphx).

As a result, both ONNX Runtime's Python provider loader and consumers such as immich-ml fail with ENOENT when loading onnxruntime/capi/libonnxruntime_providers_migraphx.so.

Expose rocmSupport in onnxruntime.passthru (without altering the C++ derivation), symlink the paired libonnxruntime_providers_migraphx.so from the already-referenced onnxruntime output into onnxruntime/capi in postFixup, and verify dlopen of the provider library in postInstallCheck.
---
 pkgs/by-name/on/onnxruntime/package.nix       |  7 +++-
 .../python-modules/onnxruntime/default.nix    | 34 +++++++++++++++++++
 2 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 28c3e21cc775..68eddaedafa4 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -417,7 +417,12 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   passthru = {
-    inherit cudaSupport cudaPackages ncclSupport; # for the python module
+    inherit
+      cudaSupport
+      cudaPackages
+      ncclSupport
+      rocmSupport
+      ; # for the python module
     inherit protobuf;
     tests = lib.optionalAttrs pythonSupport {
       python = python3Packages.onnxruntime;
diff --git a/pkgs/development/python-modules/onnxruntime/default.nix b/pkgs/development/python-modules/onnxruntime/default.nix
index 7d41fc3acb08..982eced2af05 100644
--- a/pkgs/development/python-modules/onnxruntime/default.nix
+++ b/pkgs/development/python-modules/onnxruntime/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  python,
   onnxruntime,
   autoPatchelfHook,
 
@@ -86,6 +87,21 @@ buildPythonPackage {
     packaging
   ];
 
+  # setup.py bdist_wheel omits libonnxruntime_providers_migraphx.so unless
+  # --use_migraphx is passed (which also renames the wheel to
+  # onnxruntime-migraphx). Link the paired provider library from the C++
+  # onnxruntime output (already in buildInputs) into onnxruntime/capi so both
+  # ORT's provider loader and consumers such as immich-ml find it without
+  # rebuilding the C++ package.
+  postFixup = lib.optionalString onnxruntime.passthru.rocmSupport ''
+    provider_lib="${onnxruntime}/lib/libonnxruntime_providers_migraphx.so"
+    target="$out/${python.sitePackages}/onnxruntime/capi/libonnxruntime_providers_migraphx.so"
+    test -f "$provider_lib"
+    if [ ! -e "$target" ]; then
+      ln -s "$provider_lib" "$target"
+    fi
+  '';
+
   # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
   # terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
   #
@@ -97,6 +113,24 @@ buildPythonPackage {
         "onnxruntime"
       ];
 
+  postInstallCheck =
+    lib.optionalString
+      (
+        onnxruntime.passthru.rocmSupport && !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
+      )
+      ''
+        PYTHONPATH="$out/${python.sitePackages}''${PYTHONPATH:+:$PYTHONPATH}" ${python.interpreter} -c '
+        import ctypes
+        from pathlib import Path
+        import onnxruntime as ort
+
+        assert "MIGraphXExecutionProvider" in ort.get_available_providers()
+        provider_lib = Path(ort.__file__).parent / "capi" / "libonnxruntime_providers_migraphx.so"
+        assert provider_lib.exists(), f"missing {provider_lib}"
+        ctypes.CDLL(str(provider_lib))
+        '
+      '';
+
   # src is onnxruntime.dist: the top-level onnxruntime package is updated instead
   passthru.updateScript = null;
 
