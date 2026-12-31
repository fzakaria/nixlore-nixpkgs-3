From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prefect: 3.9.5 -> 3.9.9
Date: Thu, 31 Dec 2026 13:18:27 +0000
Message-ID: <609820.patch.beb7d13f6dac@nixpkgs.nixlore.dev>
In-Reply-To: <609820@nixpkgs.nixlore.dev>
References: <609820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609820/commits/beb7d13f6dac89994c6db62de3117e72ecdaba2a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrefectHQ/prefect/compare/3.9.5...3.9.9

Changelog: https://github.com/PrefectHQ/prefect/releases/tag/3.9.9
---
 .../python-modules/fastapi/default.nix        |  15 +-
 .../python-modules/prefect/default.nix        | 155 ++++++++++--------
 2 files changed, 97 insertions(+), 73 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 6d713a3481d4..90d9e2eaf415 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -2,11 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
 
   # build-system
   pdm-backend,
 
   # dependencies
+  anyio,
   annotated-doc,
   opentelemetry-api,
   starlette,
@@ -15,7 +17,6 @@
   typing-inspection,
 
   # tests
-  anyio,
   a2wsgi,
   dirty-equals,
   flask,
@@ -27,6 +28,7 @@
   pytest-xdist,
   pytest-timeout,
   pytestCheckHook,
+  python-slugify,
   sentry-sdk,
 
   # optional-dependencies
@@ -47,24 +49,27 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi";
-  version = "0.162.0";
+  version = "0.165.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastapi";
     repo = "fastapi";
     tag = finalAttrs.version;
-    hash = "sha256-SGTilW+Y6KZ+xHHdpeZbL3dFX5WfecD5yPDmX+K0UA8=";
+    hash = "sha256-MgdgaowEeo5yepmDv0Xz9Zm5yHHsQe2n0EfEwB/jPI8=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'timeout = "20"' 'timeout = 20.0'
+      --replace-fail \
+        'timeout = "20"' \
+        'timeout = 20.0'
   '';
 
   build-system = [ pdm-backend ];
 
   dependencies = [
+    anyio
     annotated-doc
     opentelemetry-api
     starlette
@@ -127,7 +132,6 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     a2wsgi
-    anyio
     a2wsgi
     dirty-equals
     flask
@@ -140,6 +144,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     pytest-xdist
     pytest-timeout
+    python-slugify
     sentry-sdk
   ]
   ++ anyio.optional-dependencies.trio
diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 197d426a3d7a..28bb8f35cca6 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -2,104 +2,119 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  nixosTests,
-  nix-update-script,
-  pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
-  writableTmpDirAsHomeHook,
-  writeShellScriptBin,
 
+  # build-system
+  hatchling,
+  versioningit,
+
+  # dependencies
   aiosqlite,
   alembic,
-  amplitude-analytics,
-  anyio,
   apprise,
-  asgi-lifespan,
   asyncpg,
-  boto3,
-  cachetools,
   click,
-  cloudpickle,
-  coolname,
   cryptography,
   cyclopts,
   dateparser,
   docker,
+  jinja2,
+  jinja2-humanize-extension,
+  pytz,
+  readchar,
+  redis,
+  sqlalchemy,
+  # client dependencies:
+  amplitude-analytics,
+  anyio,
+  asgi-lifespan,
+  cachetools,
+  certifi,
+  cloudpickle,
+  coolname,
   exceptiongroup,
   fastapi,
   fsspec,
   graphviz,
   griffe,
-  hatchling,
   httpcore,
   httpx,
   humanize,
-  jinja2-humanize-extension,
-  jinja2,
   jsonpatch,
   jsonschema,
-  moto,
-  numpy,
   opentelemetry-api,
-  opentelemetry-distro,
-  opentelemetry-exporter-otlp,
-  opentelemetry-instrumentation,
-  opentelemetry-instrumentation-logging,
-  opentelemetry-instrumentation-system-metrics,
-  opentelemetry-sdk,
-  opentelemetry-test-utils,
-  orjson,
   packaging,
   pathspec,
-  pendulum,
   pluggy,
   prometheus-client,
+  pydantic,
   pydantic-core,
   pydantic-extra-types,
   pydantic-settings,
-  pydantic,
   pydocket,
-  pytest-asyncio,
-  pytest-env,
-  pytest-timeout,
-  pytest-xdist,
   python-dateutil,
-  python-on-whales,
   python-slugify,
-  pytz,
   pyyaml,
-  readchar,
-  respx,
   rfc3339-validator,
   rich,
-  ruamel-yaml-clib,
   ruamel-yaml,
+  ruamel-yaml-clib,
   semver,
   sniffio,
-  sqlalchemy,
   starlette,
   toml,
   typing-extensions,
-  uv,
   uvicorn,
-  versioningit,
-  watchfiles,
   websockets,
+  pendulum,
   whenever,
+
+  # optional-dependencies
+  # buildx:
+  python-on-whales,
+  # bundles:
+  uv,
+  # otel:
+  opentelemetry-distro,
+  opentelemetry-exporter-otlp,
+  opentelemetry-instrumentation,
+  opentelemetry-instrumentation-logging,
+  opentelemetry-instrumentation-system-metrics,
+  opentelemetry-test-utils,
+
+  # tests
+  boto3,
+  moto,
+  numpy,
+  opentelemetry-sdk,
+  pytest-asyncio,
+  pytest-env,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+  respx,
+  watchfiles,
+  writableTmpDirAsHomeHook,
   yamllint,
+
+  # passthru
+  nixosTests,
+  nix-update-script,
+
+  writeShellScriptBin,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.9.5";
+  version = "3.9.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-CXHpUx+BwiXRBkqPfTiiixqOHDkRhOdyL0x3JtRzzdY=";
+    hash = "sha256-xEhFVQn3jyRC6vYQTrqOgIdt1KeFNjFgKNINW1NYg20=";
   };
 
   postPatch = ''
@@ -116,15 +131,15 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
-    "apprise"
-    "certifi"
-    "python-slugify"
-    "websockets"
+    # Match botocore/aiobotocore, which also relax their dateutil <3 pins:
+    # https://github.com/PrefectHQ/prefect/pull/23826
+    "python-dateutil"
   ];
 
   nativeBuildInputs = [
     # versioningit: NotVCSError: Git not installed; assuming this isn't a Git repository
     (writeShellScriptBin "git" "false")
+
     # prefect wants to create ~/.prefect on import, which pythonImportsCheck triggers
     writableTmpDirAsHomeHook
   ];
@@ -148,12 +163,14 @@ buildPythonPackage (finalAttrs: {
     jinja2-humanize-extension
     pytz
     readchar
+    redis
     sqlalchemy
     # client dependencies
     amplitude-analytics
     anyio
     asgi-lifespan
     cachetools
+    certifi
     cloudpickle
     coolname
     exceptiongroup
@@ -167,7 +184,6 @@ buildPythonPackage (finalAttrs: {
     jsonpatch
     jsonschema
     opentelemetry-api
-    orjson
     packaging
     pathspec
     pluggy
@@ -194,8 +210,12 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ sqlalchemy.optional-dependencies.asyncio
   ++ httpx.optional-dependencies.http2
-  ++ lib.optional (pythonOlder "3.13") pendulum
-  ++ lib.optional (pythonAtLeast "3.13") whenever;
+  ++ lib.optionals (pythonOlder "3.13") [
+    pendulum
+  ]
+  ++ lib.optionals (pythonAtLeast "3.13") [
+    whenever
+  ];
 
   optional-dependencies = {
     aws = [
@@ -268,28 +288,10 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  passthru = {
-    tests = {
-      inherit (nixosTests) prefect;
-    };
-
-    # Upstream publishes every pre‐release (3.8.4.dev1, …) as a GitHub release,
-    # so restrict the updater to plain three‐component stable tags.
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    };
-  };
-
   # FIXME: build killed at ~30%
 
   doCheck = false;
   nativeCheckInputs = [
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-
     boto3
     moto
     numpy
@@ -299,17 +301,34 @@ buildPythonPackage (finalAttrs: {
     pytest-env
     pytest-timeout
     pytest-xdist
+    pytestCheckHook
     respx
     uv
     uvicorn
     watchfiles
+    writableTmpDirAsHomeHook
     yamllint
   ];
 
+  passthru = {
+    tests = {
+      inherit (nixosTests) prefect;
+    };
+
+    # Upstream publishes every pre‐release (3.8.4.dev1, …) as a GitHub release,
+    # so restrict the updater to plain three‐component stable tags.
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
   meta = {
     description = "Workflow orchestration framework for building resilient data pipelines in Python";
     homepage = "https://github.com/PrefectHQ/prefect";
-    changelog = "https://github.com/PrefectHQ/prefect/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/PrefectHQ/prefect/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       happysalada
