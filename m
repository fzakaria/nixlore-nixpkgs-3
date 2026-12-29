From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blint: 4.0.1 -> 4.2.2
Date: Tue, 29 Dec 2026 08:10:24 +0000
Message-ID: <608839.patch.456acb531d68@nixpkgs.nixlore.dev>
In-Reply-To: <608839@nixpkgs.nixlore.dev>
References: <608839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608839/commits/456acb531d6834925d7579e6de71b981d2e38bb9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/bl/blint/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index b8891bfc9a81..e064447b4c20 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -14,14 +14,14 @@
 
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
@@ -31,6 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     apkinspector
     appdirs
+    appthreat-nyxstone
     apsw
     ar
     custom-json-diff
@@ -41,6 +42,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     oras
     orjson
     packageurl-python
+    pyelftools
     pydantic
     pyyaml
     rich
@@ -50,6 +52,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "apsw"
+    "oras"
   ];
 
   pythonImportsCheck = [
@@ -68,7 +71,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
       curl
     ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = ''
+    # Subprocess tests overwrite PYTHONPATH instead of prepending REPO, dropping
+    # wrapped runtime dependencies outside a virtualenv
+    substituteInPlace tests/test_memsafe_outputs.py \
+      --replace-fail \
+        '"PYTHONPATH": str(REPO)' \
+        '"PYTHONPATH": str(REPO) + os.pathsep + env.get("PYTHONPATH", "")'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # These tests only verify general Mach-O behavior (`macho_filetype`, SDK
     # attribution, determinism) using arbitrary host binaries; `/usr/lib/libgmalloc.dylib`
     # was just picked by upstream as an on-disk dylib outside the dyld shared
@@ -92,9 +103,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_demangle"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Requires optional `nyxstone` disassembler (not packaged in Nixpkgs)
-    "test_real_macho_disassembly_keys_are_not_double_rebased"
-
     # Apple-proprietary host bundles / tools (`/System/Library/...`, `dyld_info`,
     # `xcrun`, `codesign`) are not available inside the sandbox
     "test_real_airplay_driver_is_a_platform_binary_system_plugin"
