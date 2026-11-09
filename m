From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.logfire-sdk: init at 6.3.0
Date: Mon, 09 Nov 2026 07:02:48 +0000
Message-ID: <585287.patch.8610fa5600c3@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/8610fa5600c306aa87665196b15beae1ee4254d2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../python-modules/logfire-sdk/default.nix    | 156 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 158 insertions(+)
 create mode 100644 pkgs/development/python-modules/logfire-sdk/default.nix

diff --git a/pkgs/development/python-modules/logfire-sdk/default.nix b/pkgs/development/python-modules/logfire-sdk/default.nix
new file mode 100644
index 000000000000..b1c1eb1dbd14
--- /dev/null
+++ b/pkgs/development/python-modules/logfire-sdk/default.nix
@@ -0,0 +1,156 @@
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
+  typing-extensions,
+
+  # optional dependencies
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
+  opentelemetry-instrumentation-urllib3,
+  opentelemetry-instrumentation-wsgi,
+  packaging,
+  pydantic,
+  rich,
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
+  version = "6.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "logfire";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-p05n5RT8BtSeG6dXHzNVo3yupQgpyz5UzQmJU1NNNLE=";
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
+    typing-extensions
+  ];
+
+  # Optional dependency groups whose dependencies are not in nixpkgs as of writing
+  # are omitted: aiohttp-server, agent-sandboxes, asyncpg, asyncio, aws-lambda,
+  # botocore, google-genai, litellm, dspy, mysql, pymongo, starlette, urllib,
+  # datasets, variables and fleet.
+  optional-dependencies = {
+    rich = [ rich ];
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
+    urllib3 = [ opentelemetry-instrumentation-urllib3 ];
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
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.rich;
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
+    description = "OpenTelemetry SDK for tracing, metrics, and logs";
+    downloadPage = "https://github.com/pydantic/logfire/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://logfire.pydantic.dev";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      attila
+      de11n
+      despsyched
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed587657fcf4..6ba073fc8edf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10540,6 +10540,8 @@ self: super: with self; {
 
   logfire-api = callPackage ../development/python-modules/logfire-api { };
 
+  logfire-sdk = callPackage ../development/python-modules/logfire-sdk { };
+
   logfury = callPackage ../development/python-modules/logfury { };
 
   logging-journald = callPackage ../development/python-modules/logging-journald { };
