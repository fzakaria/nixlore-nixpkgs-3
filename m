From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apache-beam: 2.77.0 -> 2.79.0
Date: Sun, 27 Dec 2026 12:10:36 +0000
Message-ID: <608023.patch.b46221b45ff8@nixpkgs.nixlore.dev>
In-Reply-To: <608023@nixpkgs.nixlore.dev>
References: <608023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608023/commits/b46221b45ff87b37cc9832c65d152be6a2d94329
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/beam/compare/v2.77.0...v2.79.0

Changelog: https://github.com/apache/beam/blob/v2.79.0/CHANGES.md
---
 .../python-modules/apache-beam/default.nix    | 69 +++++++++++++------
 1 file changed, 47 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
index 58d9e503ce28..e02113f6df91 100644
--- a/pkgs/development/python-modules/apache-beam/default.nix
+++ b/pkgs/development/python-modules/apache-beam/default.nix
@@ -9,7 +9,6 @@
   distlib,
   grpcio-tools,
   jinja2,
-  jsonpickle,
   jsonschema,
   mypy-protobuf,
   redis,
@@ -26,9 +25,11 @@
   fasteners,
   grpcio,
   httplib2,
+  jsonpickle,
   numpy,
   objsize,
   orjson,
+  packaging,
   pillow,
   proto-plus,
   protobuf,
@@ -37,8 +38,10 @@
   pymongo,
   python-dateutil,
   pytz,
+  pyyaml,
   regex,
   requests,
+  sortedcontainers,
   typing-extensions,
   zstandard,
 
@@ -54,9 +57,9 @@
   pyhamcrest,
   pytest-xdist,
   pytestCheckHook,
-  pyyaml,
   requests-mock,
   scikit-learn,
+  six,
   sqlalchemy,
   tenacity,
   testcontainers,
@@ -66,14 +69,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apache-beam";
-  version = "2.77.0";
+  version = "2.79.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "beam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JaIMkMLXfkst8HZs4fFUgRBDZ2YzyyfZd/wrgDkjp3A=";
+    hash = "sha256-yPPWOEb3qF/cCdz6lI/YslSJJe1SY4fSrNwa15jGQhM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sdks/python";
@@ -86,17 +89,22 @@ buildPythonPackage (finalAttrs: {
     ./pandas-3-compat.patch
   ];
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "distlib==0.4.3" "distlib" \
-      --replace-fail "cython>=3.2.6,<4" "cython" \
-      --replace-fail "numpy>=1.14.3,<2.5.0" "numpy" \
-      --replace-fail "==" ">="
-
-    substituteInPlace setup.py \
-      --replace-fail "numpy>=1.14.3,<2.5.0" "numpy" \
-      --replace-fail "  copy_tests_from_docs()" ""
-  '';
+  postPatch =
+    # Normalize pandas 3's default string dtype to the variant Beam maps to str.
+    # Otherwise WriteToParquet receives an unsupported logical Any type.
+    ''
+      substituteInPlace apache_beam/dataframe/io.py \
+        --replace-fail \
+          "if t == object:" \
+          "if t == object or isinstance(t, pd.StringDtype):"
+    ''
+    # Keep the website-owned YAML documentation tests out of the wheel.
+    + ''
+      substituteInPlace setup.py \
+        --replace-fail \
+          "  copy_tests_from_docs()" \
+          ""
+    '';
 
   build-system = [
     cython
@@ -106,16 +114,24 @@ buildPythonPackage (finalAttrs: {
     jsonpickle
     jsonschema
     mypy-protobuf
+    numpy
+    packaging
+    pyyaml
     redis
     setuptools
     yapf
   ];
 
+  pythonRelaxBuildSystem = [
+    "distlib"
+    "grpcio-tools"
+    "mypy-protobuf"
+  ];
+
   pythonRelaxDeps = [
-    "numpy"
     "objsize"
-    "pillow"
-    "protobuf"
+    # Beam still caps python-dateutil at <3, while nixpkgs provides 4.x.
+    "python-dateutil"
   ];
   dependencies = [
     beartype
@@ -127,9 +143,11 @@ buildPythonPackage (finalAttrs: {
     fasteners
     grpcio
     httplib2
+    jsonpickle
     numpy
     objsize
     orjson
+    packaging
     pillow
     proto-plus
     protobuf
@@ -138,8 +156,10 @@ buildPythonPackage (finalAttrs: {
     pymongo
     python-dateutil
     pytz
+    pyyaml
     regex
     requests
+    sortedcontainers
     typing-extensions
     zstandard
   ];
@@ -148,7 +168,10 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  pythonImportsCheck = [ "apache_beam" ];
+  pythonImportsCheck = [
+    "apache_beam"
+    "apache_beam.cli.main"
+  ];
 
   nativeCheckInputs = [
     docstring-parser
@@ -164,6 +187,7 @@ buildPythonPackage (finalAttrs: {
     pyyaml
     requests-mock
     scikit-learn
+    six
     sqlalchemy
     tenacity
     testcontainers
@@ -253,9 +277,6 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # ConnectionResetError: [Errno 104] Connection reset by peer
-    "test_process_exits_on_unsafe_hard_delete_with_manager"
-
     # importlib.metadata.PackageNotFoundError: No package metadata was found for pip
     "test_populate_requirements_cache_uses_find_links"
 
@@ -336,6 +357,9 @@ buildPythonPackage (finalAttrs: {
     "test_csv_splitter_08_comment"
     # nan instead of None for missing values:
     "test_convert_with_none"
+    # Pandas 3 returns int for RangeIndex.idxmin/idxmax but numpy.int64 for the generic Index used
+    # in Beam's proxy:
+    "test_idxmin_idxmax_with_empty_partition"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     #  PermissionError: [Errno 13] Permission denied: '/tmp/...'
@@ -407,6 +431,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Unified model for defining both batch and streaming data-parallel processing pipelines";
     homepage = "https://beam.apache.org/";
+    mainProgram = "beam";
     changelog = "https://github.com/apache/beam/blob/${finalAttrs.src.tag}/CHANGES.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
