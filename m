From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blint: 4.0.1 -> 4.2.2
Date: Tue, 29 Dec 2026 12:20:57 +0000
Message-ID: <608839.c8185281913@nixpkgs.nixlore.dev>
In-Reply-To: <608839@nixpkgs.nixlore.dev>
References: <608839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608839#issuecomment-8185281913
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608839](https://github.com/NixOS/nixpkgs/pull/608839)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52513854183/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · de89754303fda6afb90678e9bd93cb9053b118e1 → de89754303fda6afb90678e9bd93cb9053b118e1\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base de89754303fda6afb90678e9bd93cb9053b118e1 --head de89754303fda6afb90678e9bd93cb9053b118e1 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/bl/blint/package.nix b/pkgs/by-name/bl/blint/package.nix
index 17263c7cecfaec2a6aa0604c6079a6139826e3e7..671934f91e682b0d26b78e550a51a7ce7816e75f 100644
--- a/pkgs/by-name/bl/blint/package.nix
+++ b/pkgs/by-name/bl/blint/package.nix
@@ -8,18 +8,20 @@
   # tests
   runCommand,
   jq,
+  coreutils,
+  curl,
 }:
 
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
@@ -29,6 +31,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [
     apkinspector
     appdirs
+    appthreat-nyxstone
     apsw
     ar
     custom-json-diff
@@ -39,6 +42,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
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
@@ -48,26 +60,61 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "apsw"
+    "oras"
   ];
 
   pythonImportsCheck = [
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
+  postPatch = ''
+    # Subprocess tests overwrite PYTHONPATH instead of prepending REPO, dropping
+    # wrapped runtime dependencies outside a virtualenv
+    substituteInPlace tests/test_memsafe_outputs.py \
+      --replace-fail \
+        '"PYTHONPATH": str(REPO)' \
+        '"PYTHONPATH": str(REPO) + os.pathsep + env.get("PYTHONPATH", "")'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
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
+    # Apple-proprietary host bundles / tools (`/System/Library/...`, `dyld_info`,
+    # `xcrun`, `codesign`) are not available inside the sandbox
+    "test_real_airplay_driver_is_a_platform_binary_system_plugin"
+    "test_index_confirms_the_binds_dyld_reports_for_a_real_binary"
 
     # The test expects Apple's `strip`, whereas in Nixpkgs it's `llvm-strip`,
     # so the results differ and it fails
diff --git a/pkgs/development/python-modules/appthreat-nyxstone/default.nix b/pkgs/development/python-modules/appthreat-nyxstone/default.nix
new file mode 100644
index 0000000000000000000000000000000000000000..ae282e26d0ebbbea56344c4cd576eca5299c1424
--- /dev/null
+++ b/pkgs/development/python-modules/appthreat-nyxstone/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  libxml2,
+  llvmPackages,
+  nanobind_3,
+  pytestCheckHook,
+  python,
+  setuptools,
+  zlib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "appthreat-nyxstone";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AppThreat";
+    repo = "nyxstone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ySOmQGo+XVIKUbIiVzpjsTVhYHzB32205QCYycRRob0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/bindings/python";
+
+  postPatch = ''
+    # setuptools rejects absolute paths in Extension(sources=...)
+    substituteInPlace setup.py \
+      --replace-fail \
+        'NANOBIND_LIB = os.path.join(nanobind.source_dir(), "nb_combined.cpp")' \
+        'NANOBIND_LIB = "nanobind-src/nb_combined.cpp"'
+  '';
+
+  preBuild = ''
+    cp -rL "$(${python.pythonOnBuildForHost.interpreter} -c 'import nanobind; print(nanobind.source_dir())')" nanobind-src
+  '';
+
+  build-system = [
+    nanobind_3
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    llvmPackages.llvm.dev
+  ];
+
+  buildInputs = [
+    libxml2
+    llvmPackages.llvm
+    zlib
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  postCheck = ''
+    ${python.interpreter} tests/smoke.py
+    ${python.interpreter} tests/test.py
+  '';
+
+  pythonImportsCheck = [
+    "nyxstone"
+    "nyxstone_cpp"
+  ];
+
+  meta = {
+    description = "Python bindings for the nyxstone assembler and disassembler with structured disassembly";
+    homepage = "https://github.com/AppThreat/nyxstone";
+    changelog = "https://github.com/AppThreat/nyxstone/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d0d2e7f78847969d6f26e5abc3ac34f72a61df4..b3c1d576ed59e2370d7d0e29f6314b29f829cfb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1289,6 +1289,11 @@ self: super: with self; {
 
   approvaltests = callPackage ../development/python-modules/approvaltests { };
 
+  appthreat-nyxstone = callPackage ../development/python-modules/appthreat-nyxstone {
+    inherit (pkgs) libxml2;
+    llvmPackages = pkgs.llvmPackages_23;
+  };
+
   appthreat-vulnerability-db =
     callPackage ../development/python-modules/appthreat-vulnerability-db
       { };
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

➖ → ⏩ · 1 package
- `python315Packages.appthreat-nyxstone`

✅ → ✅ · 2 packages
- `blint.tests`
- `blint`

➖ → ✅ · 1 package
- `python314Packages.appthreat-nyxstone`

---

---
### `x86_64-linux`

➖ → ⏩ · 1 package
- `python315Packages.appthreat-nyxstone`

✅ → ✅ · 2 packages
- `blint.tests`
- `blint`

➖ → ✅ · 1 package
- `python314Packages.appthreat-nyxstone`
