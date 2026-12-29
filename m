From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blint: 4.0.1 -> 4.2.2
Date: Tue, 29 Dec 2026 08:10:24 +0000
Message-ID: <608839.patch.cd2b1faa559a@nixpkgs.nixlore.dev>
In-Reply-To: <608839@nixpkgs.nixlore.dev>
References: <608839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608839/commits/cd2b1faa559a802f1781b5c7817eb2a0f9c247f8
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/bl/blint/package.nix | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 2c794af68e32..7f3652ba4222 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "blint";
-  version = "4.0.1";
+  version = "4.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "blint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bNPJjH3L0r4KXrKA4nVhykRe3arKCxPZVYtPvKVwR60=";
+    hash = "sha256-GRQuX+XOJuEF1kJpJDaCChQnHNGlgwRNG92veITATBc=";
   };
 
   build-system = [
@@ -32,6 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     apkinspector
     appdirs
+    appthreat-nyxstone
     apsw
     ar
     custom-json-diff
@@ -42,6 +43,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
     oras
     orjson
     packageurl-python
+    # blint >= 4.2.2 requires pyelftools >= 0.33 for DWARF 5 normalization
+    # Requires https://github.com/NixOS/nixpkgs/pull/608833
+    (pyelftools.overridePythonAttrs (old: {
+      version = "0.33";
+      src = old.src.override {
+        tag = "v0.33";
+        hash = "sha256-NqF5A6PRl4uncwNS9j44fIV7ovlljiucvV2Msv0LK/w=";
+      };
+    }))
     pydantic
     pyyaml
     rich
@@ -51,6 +61,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "apsw"
+    "oras"
   ];
 
   pythonImportsCheck = [
@@ -70,7 +81,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
       gitMinimal
     ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    # Keep existing PYTHONPATH entries so subprocess tests still find Nixpkgs dependencies:
+    # https://github.com/owasp-dep-scan/blint/blob/26cf6e1cf56eeec357404ef543520f0977b69546/tests/test_memsafe_outputs.py#L397
+    # https://github.com/owasp-dep-scan/blint/blob/26cf6e1cf56eeec357404ef543520f0977b69546/tests/test_memsafe_outputs.py#L414
+    substituteInPlace tests/test_memsafe_outputs.py \
+      --replace-fail \
+        '"PYTHONPATH": str(REPO)' \
+        '"PYTHONPATH": str(REPO) + os.pathsep + env.get("PYTHONPATH", "")'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Replace hardcoded macos system paths with packages from nixpkgs so tests work inside the sandbox
     # (libgmalloc.dylib is only used as a sample Mach-O dylib on disk, so any other dylib works)
     substituteInPlace tests/test_binary.py \
@@ -80,7 +100,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     substituteInPlace tests/test_binary.py tests/test_cache.py tests/test_determinism.py \
       --replace-fail '"/usr/bin/git"' '"${lib.getExe gitMinimal}"'
     # Keep existing PYTHONPATH entries so subprocess tests still find Nixpkgs dependencies
-    # https://github.com/owasp-dep-scan/blint/blob/fc39d1202f550d701a9f6564230488aa96e8cc26/tests/test_determinism.py#L275
+    # https://github.com/owasp-dep-scan/blint/blob/26cf6e1cf56eeec357404ef543520f0977b69546/tests/test_determinism.py#L275
     substituteInPlace tests/test_determinism.py \
       --replace-fail \
         'env={**os.environ, "PYTHONPATH": str(REPO_ROOT)},' \
@@ -92,9 +112,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_demangle"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Requires optional `nyxstone` disassembler (not packaged in Nixpkgs)
-    "test_real_macho_disassembly_keys_are_not_double_rebased"
-
     # Needs Apple system files or tools not available in the sandbox
     # (/System/Library, dyld_info, xcrun, codesign)
     "test_real_airplay_driver_is_a_platform_binary_system_plugin"
