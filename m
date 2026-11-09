From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.logfire: 4.41.0 -> 5.5.0
Date: Mon, 09 Nov 2026 07:02:48 +0000
Message-ID: <585287.patch.2db2d983a1fa@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/2db2d983a1faee6849bdcc10e7208f0e8cfa7ef9
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pydantic/logfire/compare/v4.41.0...v5.5.0

Changelog: https://logfire.pydantic.dev/docs/release-notes
Assisted-by: OpenCode (GPT 6.1 Terra)
---
 .../python-modules/logfire-sdk/default.nix    | 160 ++++++++++++++++
 .../python-modules/logfire/default.nix        | 172 +-----------------
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 172 insertions(+), 162 deletions(-)
 create mode 100644 pkgs/development/python-modules/logfire-sdk/default.nix

diff --git a/pkgs/development/python-modules/logfire-sdk/default.nix b/pkgs/development/python-modules/logfire-sdk/default.nix
new file mode 100644
index 000000000000..44dbb85a04d7
--- /dev/null
+++ b/pkgs/development/python-modules/logfire-sdk/default.nix
@@ -0,0 +1,160 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  certifi,
+  executing,
+  opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-instrumentation,
+  opentelemetry-sdk,
+  opentelemetry-semantic-conventions,
+  protobuf,
+  requests,
+  rich,
+  tomli,
+  typing-extensions,
+
+  # optional dependencies
+  httpx,
+  litestar,
+  opentelemetry-instrumentation-aiohttp-client,
+  opentelemetry-instrumentation-asgi,
+  opentelemetry-instrumentation-celery,
+  opentelemetry-instrumentation-django,
+  opentelemetry-instrumentation-fastapi,
+  opentelemetry-instrumentation-flask,
+  opentelemetry-instrumentation-httpx,
+  opentelemetry-instrumentation-psycopg,
+  opentelemetry-instrumentation-psycopg2,
+  opentelemetry-instrumentation-redis,
+  opentelemetry-instrumentation-requests,
+  opentelemetry-instrumentation-sqlalchemy,
+  opentelemetry-instrumentation-sqlite3,
+  opentelemetry-instrumentation-system-metrics,
+  opentelemetry-instrumentation-wsgi,
+  packaging,
+  pydantic,
+  starlette,
+  uvicorn,
+
+  # tests
+  anyio,
+  dirty-equals,
+  inline-snapshot,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "logfire-sdk";
+  version = "5.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "logfire";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CtYB3Xn89Pjt5G8sTtsybis8KSA/EKj1YyTFXjJniZI=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/logfire-sdk";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    certifi
+    executing
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-instrumentation
+    opentelemetry-sdk
+    opentelemetry-semantic-conventions
+    protobuf
+    requests
+    rich
+    typing-extensions
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+
+  # Optional dependency groups whose dependencies are not in nixpkgs as of writing
+  # are omitted: aiohttp-server, agent-sandboxes, asyncpg, aws-lambda,
+  # google-genai, litellm, dspy, mysql, pymongo, starlette, urllib, datasets,
+  # variables and fleet.
+  optional-dependencies = {
+    gateway = [
+      httpx
+      starlette
+      uvicorn
+    ];
+    litestar = [
+      litestar
+      pydantic
+      opentelemetry-instrumentation-asgi
+    ];
+    asgi = [ opentelemetry-instrumentation-asgi ];
+    wsgi = [ opentelemetry-instrumentation-wsgi ];
+    aiohttp = [ opentelemetry-instrumentation-aiohttp-client ];
+    aiohttp-client = [ opentelemetry-instrumentation-aiohttp-client ];
+    celery = [ opentelemetry-instrumentation-celery ];
+    django = [
+      opentelemetry-instrumentation-asgi
+      opentelemetry-instrumentation-django
+    ];
+    fastapi = [ opentelemetry-instrumentation-fastapi ];
+    flask = [ opentelemetry-instrumentation-flask ];
+    httpx = [ opentelemetry-instrumentation-httpx ];
+    sqlalchemy = [ opentelemetry-instrumentation-sqlalchemy ];
+    psycopg = [
+      opentelemetry-instrumentation-psycopg
+      packaging
+    ];
+    psycopg2 = [
+      opentelemetry-instrumentation-psycopg2
+      packaging
+    ];
+    redis = [ opentelemetry-instrumentation-redis ];
+    requests = [ opentelemetry-instrumentation-requests ];
+    sqlite3 = [ opentelemetry-instrumentation-sqlite3 ];
+    system-metrics = [ opentelemetry-instrumentation-system-metrics ];
+  };
+
+  pythonImportsCheck = [ "logfire" ];
+
+  nativeCheckInputs = [
+    anyio
+    dirty-equals
+    inline-snapshot
+    pydantic
+    pytestCheckHook
+  ];
+
+  # The full workspace suite requires many optional integrations and services.
+  # Use an isolated pytest configuration to avoid its optional warning filters.
+  pytestFlags = [
+    "-c"
+    "/dev/null"
+    "-p"
+    "no:cacheprovider"
+    "../tests/test_db_statement_summary.py"
+    "../tests/test_secret_scrubbing.py"
+    "../tests/test_baggage.py"
+  ];
+
+  meta = {
+    changelog = "https://logfire.pydantic.dev/docs/release-notes";
+    description = "The best Python observability tool! 🪵🔥";
+    downloadPage = "https://github.com/pydantic/logfire/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://logfire.pydantic.dev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/logfire/default.nix b/pkgs/development/python-modules/logfire/default.nix
index 7a15197b4794..e5d405fb3934 100644
--- a/pkgs/development/python-modules/logfire/default.nix
+++ b/pkgs/development/python-modules/logfire/default.nix
@@ -1,192 +1,40 @@
 {
   buildPythonPackage,
-  callPackage,
-  fetchFromGitHub,
   lib,
+  versionCheckHook,
 
   # build-system
   hatchling,
 
   # dependencies
-  executing,
-  opentelemetry-exporter-otlp-proto-http,
-  opentelemetry-instrumentation,
-  opentelemetry-sdk,
-  protobuf,
-  rich,
-  tomli,
-  typing-extensions,
-
-  # optional dependencies
-  opentelemetry-instrumentation-aiohttp-client,
-  opentelemetry-instrumentation-asgi,
-  opentelemetry-instrumentation-celery,
-  opentelemetry-instrumentation-django,
-  opentelemetry-instrumentation-fastapi,
-  opentelemetry-instrumentation-flask,
-  opentelemetry-instrumentation-httpx,
-  opentelemetry-instrumentation-psycopg,
-  opentelemetry-instrumentation-psycopg2,
-  opentelemetry-instrumentation-redis,
-  opentelemetry-instrumentation-requests,
-  opentelemetry-instrumentation-sqlalchemy,
-  opentelemetry-instrumentation-sqlite3,
-  opentelemetry-instrumentation-system-metrics,
-  opentelemetry-instrumentation-wsgi,
-  packaging,
-
-  # test dependencies
-  anthropic,
-  anyio,
-  asyncpg,
-  cloudpickle,
-  dirty-equals,
-  google-genai,
-  inline-snapshot,
-  litellm,
-  logfire-api,
-  loguru,
-  mysql-connector-python,
-  openai-agents,
-  pandas,
-  pymongo,
-  pymysql,
-  pytest-django,
-  pytest-vcr,
-  pytest-xdist,
-  pytestCheckHook,
-  redis,
-  requests-mock,
-  sqlmodel,
-  structlog,
-  testcontainers,
+  logfire-sdk,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "logfire";
-  version = "4.41.0";
+  inherit (logfire-sdk) version src;
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "pydantic";
-    repo = "logfire";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0k0xfsnNwtdmI8Pfh6kBhTwG8J31ybsd7mN9vjsIwk4=";
-  };
+  sourceRoot = "${finalAttrs.src.name}/logfire";
 
   build-system = [ hatchling ];
 
-  dependencies = [
-    executing
-    opentelemetry-exporter-otlp-proto-http
-    opentelemetry-instrumentation
-    opentelemetry-sdk
-    protobuf
-    rich
-    tomli
-    typing-extensions
-  ];
+  dependencies = [ logfire-sdk ];
 
-  # Some optional dependencies are commented out because the deps they require
-  # are not in nixpkgs as of writing
-  optional-dependencies = {
-    aiohttp = [ opentelemetry-instrumentation-aiohttp-client ];
-    aiohttp-client = [ opentelemetry-instrumentation-aiohttp-client ];
-    # aiohttp-server = [ opentelemetry-instrumentation-aiohttp-server ];
-    asgi = [ opentelemetry-instrumentation-asgi ];
-    # asyncpg = [ opentelemetry-instrumentation-asyncpg ];
-    # aws-lambda = [ opentelemetry-instrumentation-aws-lambda ];
-    celery = [ opentelemetry-instrumentation-celery ];
-    django = [
-      opentelemetry-instrumentation-asgi
-      opentelemetry-instrumentation-django
-    ];
-    # dspy = [ opentelemetry-instrumentation-dspy ];
-    fastapi = [ opentelemetry-instrumentation-fastapi ];
-    flask = [ opentelemetry-instrumentation-flask ];
-    # google-genai = [ opentelemetry-instrumentation-google-genai ];
-    httpx = [ opentelemetry-instrumentation-httpx ];
-    # litellm = [ opentelemetry-instrumentation-litellm ];
-    # mysql = [ opentelemetry-instrumentation-mysql ];
-    psycopg = [
-      opentelemetry-instrumentation-psycopg
-      packaging
-    ];
-    psycopg2 = [
-      opentelemetry-instrumentation-psycopg2
-      packaging
-    ];
-    # pymongo = [ opentelemetry-instrumentation-pymongo ];
-    redis = [ opentelemetry-instrumentation-redis ];
-    requests = [ opentelemetry-instrumentation-requests ];
-    sqlalchemy = [ opentelemetry-instrumentation-sqlalchemy ];
-    sqlite3 = [ opentelemetry-instrumentation-sqlite3 ];
-    # starlette = [ opentelemetry-instrumentation-starlette ];
-    system-metrics = [ opentelemetry-instrumentation-system-metrics ];
-    wsgi = [ opentelemetry-instrumentation-wsgi ];
-  };
+  optional-dependencies = logfire-sdk.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "logfire" ];
 
-  # Too many outdated snapshots that fail with inline-snapshot
-  doCheck = false;
-
-  nativeCheckInputs = [
-    anthropic
-    anyio
-    asyncpg
-    cloudpickle
-    dirty-equals
-    google-genai
-    inline-snapshot
-    litellm
-    logfire-api
-    loguru
-    mysql-connector-python
-    openai-agents
-    pandas
-    pymongo
-    pymysql
-    pytest-django
-    pytest-vcr
-    pytest-xdist
-    pytestCheckHook
-    redis
-    requests-mock
-    sqlmodel
-    structlog
-    testcontainers
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
-
-  disabledTestPaths = [
-    # Tests that require the commented optional dependencies above
-    "tests/otel_integrations/test_aiohttp_server.py"
-    "tests/otel_integrations/test_asyncpg.py"
-    "tests/otel_integrations/test_aws_lambda.py"
-    "tests/otel_integrations/test_google_genai.py"
-    "tests/otel_integrations/test_mysql.py"
-    "tests/otel_integrations/test_pymongo.py"
-    "tests/otel_integrations/test_starlette.py"
-
-    # No module named 'pydantic_ai'
-    "tests/otel_integrations/test_pydantic_ai.py"
-
-    # DeprecationWarning: The @wait_container_is_ready decorator is deprecated and will be removed in a future version. Use structured wait strategies instead: container.waiting_for(HttpWaitStrategy(8080).for_status_code(200)) or container.waiting_for(LogMessageWaitStrategy('ready'))
-    "tests/otel_integrations/test_celery.py"
-    "tests/otel_integrations/test_redis.py"
-
-    # Requires network
-    "tests/test_query_client.py"
-    "tests/otel_integrations/test_openai.py"
-    "tests/otel_integrations/test_openai_agents.py"
-  ];
+  # This distribution only provides the console script; the SDK runs the tests.
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   meta = {
     changelog = "https://logfire.pydantic.dev/docs/release-notes";
     description = "Uncomplicated Observability for Python and beyond";
     downloadPage = "https://github.com/pydantic/logfire/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://logfire.pydantic.dev";
+    mainProgram = "logfire";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       de11n
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fcd9153317d3..3e87cdda5dc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10538,6 +10538,8 @@ self: super: with self; {
 
   logfire-api = callPackage ../development/python-modules/logfire-api { };
 
+  logfire-sdk = callPackage ../development/python-modules/logfire-sdk { };
+
   logfury = callPackage ../development/python-modules/logfury { };
 
   logging-journald = callPackage ../development/python-modules/logging-journald { };
