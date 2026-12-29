From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blint: fix build on darwin
Date: Tue, 29 Dec 2026 03:38:36 +0000
Message-ID: <608792.patch.131ff3db614b@nixpkgs.nixlore.dev>
In-Reply-To: <608792@nixpkgs.nixlore.dev>
References: <608792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608792/commits/131ff3db614ba3eb627016bdb6c685a499c17b08
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/bl/blint/package.nix | 47 +++++++++++++++++++++++++------
 1 file changed, 39 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 17263c7cecfa..2c794af68e32 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -8,6 +8,9 @@
   # tests
   runCommand,
   jq,
+  coreutils,
+  curl,
+  gitMinimal,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -54,20 +57,48 @@ python3Packages.buildPythonApplication (finalAttrs: {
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
+      gitMinimal
+    ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Replace hardcoded macos system paths with packages from nixpkgs so tests work inside the sandbox
+    # (libgmalloc.dylib is only used as a sample Mach-O dylib on disk, so any other dylib works)
+    substituteInPlace tests/test_binary.py \
+      --replace-fail '"/bin/ls"' '"${lib.getExe' coreutils "ls"}"' \
+      --replace-fail '"/usr/lib/libgmalloc.dylib"' '"${lib.getLib curl}/lib/libcurl.dylib"' \
+      --replace-fail '"/usr/bin/curl"' '"${lib.getExe curl}"'
+    substituteInPlace tests/test_binary.py tests/test_cache.py tests/test_determinism.py \
+      --replace-fail '"/usr/bin/git"' '"${lib.getExe gitMinimal}"'
+    # Keep existing PYTHONPATH entries so subprocess tests still find Nixpkgs dependencies
+    # https://github.com/owasp-dep-scan/blint/blob/fc39d1202f550d701a9f6564230488aa96e8cc26/tests/test_determinism.py#L275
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
+    # Needs Apple system files or tools not available in the sandbox
+    # (/System/Library, dyld_info, xcrun, codesign)
+    "test_real_airplay_driver_is_a_platform_binary_system_plugin"
+    "test_index_confirms_the_binds_dyld_reports_for_a_real_binary"
 
     # The test expects Apple's `strip`, whereas in Nixpkgs it's `llvm-strip`,
     # so the results differ and it fails
