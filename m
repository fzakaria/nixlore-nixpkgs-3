From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blint: fix build on darwin
Date: Tue, 29 Dec 2026 06:13:35 +0000
Message-ID: <608792.c8176421125@nixpkgs.nixlore.dev>
In-Reply-To: <608792@nixpkgs.nixlore.dev>
References: <608792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608792#issuecomment-8176421125
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229061335.HWqL3VaoNX6Y0fYgItZEdKJprNnYSV8XJzgwKs8WNng@z>

## :white_check_mark: `npb` result for [#608792](https://github.com/NixOS/nixpkgs/pull/608792)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52461138952/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ee1394c2db38df628588ca0fc39e5d17fc73247d → ee1394c2db38df628588ca0fc39e5d17fc73247d\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base ee1394c2db38df628588ca0fc39e5d17fc73247d --head ee1394c2db38df628588ca0fc39e5d17fc73247d --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 17263c7cecfaec2a6aa0604c6079a6139826e3e7..b8891bfc9a81b97b6cfc1cfd3221abd6981094ec 100644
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
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 2 packages
- `blint.tests`
- `blint`

---

---
### `x86_64-linux`

✅ → ✅ · 2 packages
- `blint.tests`
- `blint`
