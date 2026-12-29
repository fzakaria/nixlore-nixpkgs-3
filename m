From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] blint: fix build on darwin
Date: Tue, 29 Dec 2026 03:38:36 +0000
Message-ID: <608792.patch.b2f8c483f086@nixpkgs.nixlore.dev>
In-Reply-To: <608792@nixpkgs.nixlore.dev>
References: <608792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608792/commits/b2f8c483f086de1c73829410162118eeb523955c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229033836.u7QO8Bn2ez6-lkqZL4c5MX4NEsJp8CxIzU635i3K5YM@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/bl/blint/package.nix | 47 +++++++++++++++++++++++++------
 1 file changed, 39 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 17263c7cecfa..b8891bfc9a81 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -8,6 +8,8 @@
   # tests
   runCommand,
   jq,
+  coreutils,
+  curl,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -54,20 +56,49 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "blint"
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-    pytest-cov-stub
-    writableTmpDirAsHomeHook
-  ];
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytestCheckHook
+      pytest-cov-stub
+      writableTmpDirAsHomeHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      coreutils
+      curl
+    ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # These tests only verify general Mach-O behavior (`macho_filetype`, SDK
+    # attribution, determinism) using arbitrary host binaries; `/usr/lib/libgmalloc.dylib`
+    # was just picked by upstream as an on-disk dylib outside the dyld shared
+    # cache. Substitute Nixpkgs equivalents so they run in the Darwin sandbox.
+    substituteInPlace tests/test_binary.py \
+      --replace-fail '"/bin/ls"' '"${lib.getExe' coreutils "ls"}"' \
+      --replace-fail '"/usr/lib/libgmalloc.dylib"' '"${lib.getLib curl}/lib/libcurl.dylib"' \
+      --replace-fail '"/usr/bin/curl"' '"${lib.getExe curl}"' \
+      --replace-fail '"/usr/bin/git"' '"${lib.getExe curl}"'
+    substituteInPlace tests/test_cache.py tests/test_determinism.py \
+      --replace-fail '"/usr/bin/git"' '"${lib.getExe curl}"'
+    # Upstream bug: line 275 drops existing PYTHONPATH entries needed outside a venv
+    substituteInPlace tests/test_determinism.py \
+      --replace-fail \
+        'env={**os.environ, "PYTHONPATH": str(REPO_ROOT)},' \
+        'env={**os.environ, "PYTHONPATH": str(REPO_ROOT) + os.pathsep + os.environ.get("PYTHONPATH", "")},'
+  '';
 
   disabledTests = [
     # only runs on windows and fails, obviously
     "test_demangle"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # `/bin/ls` and `/usr/lib/libgmalloc.dylib` are not available when testing
-    # inside the sandbox
-    "test_macho_metadata_exposes_filetype"
+    # Requires optional `nyxstone` disassembler (not packaged in Nixpkgs)
+    "test_real_macho_disassembly_keys_are_not_double_rebased"
+
+    # Apple-proprietary host bundles / tools (`/System/Library/...`, `dyld_info`,
+    # `xcrun`, `codesign`) are not available inside the sandbox
+    "test_real_airplay_driver_is_a_platform_binary_system_plugin"
+    "test_index_confirms_the_binds_dyld_reports_for_a_real_binary"
 
     # The test expects Apple's `strip`, whereas in Nixpkgs it's `llvm-strip`,
     # so the results differ and it fails
