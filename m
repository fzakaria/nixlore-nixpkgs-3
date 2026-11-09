From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.logfire: drop
Date: Mon, 09 Nov 2026 07:02:49 +0000
Message-ID: <585287.patch.2c8df2066bfd@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287/commits/2c8df2066bfd5d92cb07f1325c67aa17b994face
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 .../python-modules/logfire/default.nix        | 196 ------------------
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 -
 3 files changed, 1 insertion(+), 198 deletions(-)
 delete mode 100644 pkgs/development/python-modules/logfire/default.nix

diff --git a/pkgs/development/python-modules/logfire/default.nix b/pkgs/development/python-modules/logfire/default.nix
deleted file mode 100644
index 7a15197b4794..000000000000
--- a/pkgs/development/python-modules/logfire/default.nix
+++ /dev/null
@@ -1,196 +0,0 @@
-{
-  buildPythonPackage,
-  callPackage,
-  fetchFromGitHub,
-  lib,
-
-  # build-system
-  hatchling,
-
-  # dependencies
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
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "logfire";
-  version = "4.41.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "pydantic";
-    repo = "logfire";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0k0xfsnNwtdmI8Pfh6kBhTwG8J31ybsd7mN9vjsIwk4=";
-  };
-
-  build-system = [ hatchling ];
-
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
-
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
-
-  pythonImportsCheck = [ "logfire" ];
-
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
-
-  meta = {
-    changelog = "https://logfire.pydantic.dev/docs/release-notes";
-    description = "Uncomplicated Observability for Python and beyond";
-    downloadPage = "https://github.com/pydantic/logfire/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://logfire.pydantic.dev";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      de11n
-      despsyched
-    ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index d22e248738da..19a1e6ec43e1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -436,6 +436,7 @@ mapAliases {
   llamaindex-py-client = throw "'llamaindex-pyclient' has been removed as it was removed from upstream"; # Added 2026-04-03
   llfuse = throw "'llfuse' hase been removed, as it depends on fuse2, and is no longer developed. Please use 'mfusepy' instead"; # Added 2026-05-20
   lmcloud = throw "'lmcloud' has been renamed to/replaced by 'pylamarzocco'"; # Converted to throw 2025-10-29
+  logfire = warnAlias "'logfire' has been renamed to 'logfire-sdk'" logfire-sdk; # Added 2026-12-30
   logilab_common = throw "'logilab_common' has been renamed to/replaced by 'logilab-common'"; # Converted to throw 2025-10-29
   loo-py = throw "'loo-py' has been renamed to/replaced by 'loopy'"; # Converted to throw 2025-10-29
   lrcalc-python = warnAlias "'lrcalc-python' has been renamed to 'lrcalc'" lrcalc; # Added 2026-12-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ba073fc8edf..f149f8677a2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10536,8 +10536,6 @@ self: super: with self; {
 
   logboth = callPackage ../development/python-modules/logboth { };
 
-  logfire = callPackage ../development/python-modules/logfire { };
-
   logfire-api = callPackage ../development/python-modules/logfire-api { };
 
   logfire-sdk = callPackage ../development/python-modules/logfire-sdk { };
