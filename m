From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] Revert "[Backport staging-26.11] python3Packages.pydantic: 2.13.4 -> 2.14.4"
Date: Thu, 24 Dec 2026 09:41:45 +0000
Message-ID: <606832.patch.540a73876c15@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/540a73876c15a354b03bf5370a25236b9533b8b0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-core/default.nix  | 105 +++++++++---------
 .../python-modules/pydantic/default.nix       |  30 ++---
 2 files changed, 70 insertions(+), 65 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index 29d670670dc2..fdb5c4e29970 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -8,7 +8,6 @@
   hypothesis,
   inline-snapshot,
   pytest-benchmark,
-  pytest-examples,
   pytest-run-parallel,
   pytest-timeout,
   pytest-mock,
@@ -17,64 +16,66 @@
   typing-inspection,
 }:
 
-buildPythonPackage (finalAttrs: {
-  pname = "pydantic-core";
-  version = "2.50.5";
-  pyproject = true;
+let
+  pydantic-core = buildPythonPackage rec {
+    pname = "pydantic-core";
+    version = "2.46.4";
+    pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "pydantic";
-    repo = "pydantic";
-    tag = "core-v${finalAttrs.version}";
-    hash = "sha256-RZ70cbRbA+fNAgzZdEQbklTICmvvtz0oD53ZqUCQPzg=";
-  };
+    src = fetchFromGitHub {
+      owner = "pydantic";
+      repo = "pydantic";
+      tag = "core-v${version}";
+      hash = "sha256-G4Xo6BF6tOn4g/qG3RNDP3/+lYnCOuw3AB1OrVOGcSA=";
+    };
 
-  sourceRoot = "${finalAttrs.src.name}/pydantic-core";
+    sourceRoot = "${src.name}/pydantic-core";
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      sourceRoot
-      ;
-    hash = "sha256-D1oZbsjTEh6f4Quo9bBEz5WtB4L+zeQPxxqDkC8w5Vc=";
-  };
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      hash = "sha256-5L317YTV7/Bc/YJLLzc745oJntiYkcZupdeUxiQwcOU=";
+    };
 
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    rustPlatform.maturinBuildHook
-  ];
+    nativeBuildInputs = [
+      rustPlatform.cargoSetupHook
+      rustPlatform.maturinBuildHook
+    ];
 
-  dependencies = [ typing-extensions ];
+    dependencies = [ typing-extensions ];
 
-  pythonImportsCheck = [ "pydantic_core" ];
+    pythonImportsCheck = [ "pydantic_core" ];
 
-  # escape infinite recursion with pydantic via inline-snapshot
-  doCheck = false;
-  passthru = {
-    # bulk updater uses wrong tag
-    skipBulkUpdate = true;
-    tests.pytest = finalAttrs.overrideAttrs { doInstallCheck = true; };
-  };
+    # escape infinite recursion with pydantic via inline-snapshot
+    doCheck = false;
+    passthru = {
+      # bulk updater uses wrong tag
+      skipBulkUpdate = true;
+      tests.pytest = pydantic-core.overridePythonAttrs { doCheck = true; };
+    };
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    hypothesis
-    inline-snapshot
-    pytest-timeout
-    dirty-equals
-    pytest-benchmark
-    pytest-examples
-    pytest-mock
-    pytest-run-parallel
-    typing-inspection
-  ];
+    nativeCheckInputs = [
+      pytestCheckHook
+      hypothesis
+      inline-snapshot
+      pytest-timeout
+      dirty-equals
+      pytest-benchmark
+      pytest-mock
+      pytest-run-parallel
+      typing-inspection
+    ];
 
-  meta = {
-    description = "Core validation logic for pydantic written in rust";
-    homepage = "https://github.com/pydantic/pydantic/tree/main/pydantic-core";
-    license = lib.licenses.mit;
-    inherit (pydantic.meta) maintainers;
+    meta = {
+      description = "Core validation logic for pydantic written in rust";
+      homepage = "https://github.com/pydantic/pydantic/tree/main/pydantic-core";
+      license = lib.licenses.mit;
+      inherit (pydantic.meta) maintainers;
+    };
   };
-})
+in
+pydantic-core
diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index d7a6ac511dd6..08df80d3936b 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   hatchling,
@@ -26,18 +27,27 @@
   pytest-timeout,
 }:
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage rec {
   pname = "pydantic";
-  version = "2.14.4";
+  version = "2.13.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-RZ70cbRbA+fNAgzZdEQbklTICmvvtz0oD53ZqUCQPzg=";
+    tag = "v${version}";
+    hash = "sha256-G4Xo6BF6tOn4g/qG3RNDP3/+lYnCOuw3AB1OrVOGcSA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "pytest-9.1-compat.patch";
+      url = "https://github.com/pydantic/pydantic/commit/f257d0155c6643fbda9516af6b2c4ca082ed7651.patch";
+      excludes = [ "uv.lock" ];
+      hash = "sha256-azclSDYY/H8RcerNvI07njwLzr8fyIZ17nM18y/edVo=";
+    })
+  ];
+
   postPatch = ''
     sed -i "/--benchmark/d" pyproject.toml
   '';
@@ -69,22 +79,16 @@ buildPythonPackage (finalAttrs: {
     pytest-timeout
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+  ++ lib.concatAttrValues optional-dependencies;
 
   disabledTestPaths = [
     "tests/benchmarks"
     "tests/pydantic_core/benchmarks"
 
     # avoid cyclic dependency
-    "tests/pydantic_core/test_docstrings.py"
     "tests/test_docs.py"
   ];
 
-  disabledTests = [
-    # succeeds unexpectedly
-    "test_exceptions_and_markers_report_python_references"
-  ];
-
   pythonImportsCheck = [ "pydantic" ];
 
   passthru = {
@@ -95,11 +99,11 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Data validation and settings management using Python type hinting";
     homepage = "https://github.com/pydantic/pydantic";
-    changelog = "https://github.com/pydantic/pydantic/blob/${finalAttrs.src.tag}/HISTORY.md";
+    changelog = "https://github.com/pydantic/pydantic/blob/${src.tag}/HISTORY.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       booxter
       wd15
     ];
   };
-})
+}
