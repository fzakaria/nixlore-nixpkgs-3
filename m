From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.opentelemetry-instrumentation: 0.64b0 -> 0.67b2
Date: Sun, 08 Nov 2026 22:59:54 +0000
Message-ID: <585167.patch.a75f308c2c08@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/a75f308c2c088e06aba98e0de11fc1ce1ca2211a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-python-contrib/compare/v0.64b0...v0.67b2

Changelog: https://github.com/open-telemetry/opentelemetry-python-contrib/releases/tag/vv0.67b2
---
 .../default.nix                               | 40 +++++++++++++++++++
 .../default.nix                               | 16 ++++++--
 .../default.nix                               |  8 +++-
 .../default.nix                               |  9 ++---
 .../default.nix                               |  6 +++
 .../default.nix                               |  9 +++--
 .../default.nix                               | 12 ++++--
 .../default.nix                               | 12 ++++--
 .../default.nix                               |  8 +++-
 .../default.nix                               |  6 +++
 .../default.nix                               | 12 ++++--
 .../default.nix                               | 13 ++++--
 .../default.nix                               |  8 ++--
 .../default.nix                               |  5 ++-
 .../default.nix                               | 22 +++++-----
 .../default.nix                               |  6 +++
 .../default.nix                               |  6 +++
 .../default.nix                               |  4 ++
 .../default.nix                               |  8 ++--
 .../default.nix                               |  6 ++-
 .../opentelemetry-instrumentation/default.nix | 11 ++---
 .../default.nix                               |  3 +-
 .../opentelemetry-sdk/default.nix             |  2 -
 23 files changed, 170 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix
new file mode 100644
index 000000000000..359614009c96
--- /dev/null
+++ b/pkgs/development/python-modules/opentelemetry-exporter-otlp-common/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  hatchling,
+  opentelemetry-api,
+  opentelemetry-exporter-http-transport,
+  opentelemetry-instrumentation,
+  opentelemetry-sdk,
+  opentelemetry-test-utils,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  inherit (opentelemetry-api) src;
+  inherit (opentelemetry-instrumentation) version;
+  pname = "opentelemetry-exporter-otlp-common";
+  pyproject = true;
+
+  sourceRoot = "${opentelemetry-api.src.name}/exporter/opentelemetry-exporter-otlp-common";
+
+  build-system = [ hatchling ];
+
+  dependencies = [ opentelemetry-sdk ];
+
+  optional-dependencies = {
+    http = [ opentelemetry-exporter-http-transport ];
+  };
+
+  nativeCheckInputs = [
+    opentelemetry-test-utils
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.http;
+
+  pythonImportsCheck = [ "opentelemetry.exporter.otlp.common" ];
+
+  meta = opentelemetry-api.meta // {
+    homepage = "https://github.com/open-telemetry/opentelemetry-python/tree/main/exporter/opentelemetry-exporter-otlp-common";
+    description = "OpenTelemetry OTLP HTTP export utilities";
+  };
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
index 0e21bdd1ca71..e8ead906012a 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
@@ -11,7 +11,7 @@
   aiohttp,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-aiohttp-client";
   pyproject = true;
@@ -21,14 +21,21 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    aiohttp
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
     opentelemetry-util-http
     wrapt
+
+    # Setting doCheck = false causes nativeCheckInputs to be ignored, so
+    # duplicating them for pythonImportsCheck to pass with doCheck = false.
+    aiohttp
   ];
 
+   optional-dependencies = {
+     instruments = [ aiohttp ];
+   };
+
   # missing https://github.com/ezequielramos/http-server-mock
   # which looks unmaintained
   doCheck = false;
@@ -36,7 +43,8 @@ buildPythonPackage {
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.instruments;
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.aiohttp_client" ];
 
@@ -44,4 +52,4 @@ buildPythonPackage {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-aiohttp-client";
     description = "OpenTelemetry Instrumentation for aiohttp-client";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
index 422778056522..dcb9cf1aa9e8 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
@@ -8,6 +8,7 @@
   opentelemetry-test-utils,
   opentelemetry-util-http,
   pytestCheckHook,
+  wrapt,
 }:
 
 buildPythonPackage {
@@ -21,12 +22,17 @@ buildPythonPackage {
 
   dependencies = [
     asgiref
-    opentelemetry-instrumentation
     opentelemetry-api
+    opentelemetry-instrumentation
     opentelemetry-semantic-conventions
     opentelemetry-util-http
+    wrapt
   ];
 
+  optional-dependencies = {
+    instruments = [ asgiref ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
index fdfce885ae01..409994f09c20 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   buildPythonPackage,
   hatchling,
   opentelemetry-api,
@@ -11,7 +10,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-celery";
   pyproject = true;
@@ -22,7 +21,6 @@ buildPythonPackage {
 
   dependencies = [
     billiard
-    celery
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
@@ -35,7 +33,8 @@ buildPythonPackage {
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.instruments;
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.celery" ];
 
@@ -43,4 +42,4 @@ buildPythonPackage {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-celery";
     description = "Celery instrumentation for OpenTelemetry";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix
index 6f02e4cb9f07..3647805190a5 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-dbapi/default.nix
@@ -6,6 +6,7 @@
   opentelemetry-instrumentation,
   opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
+  wrapt,
 }:
 
 buildPythonPackage {
@@ -21,8 +22,13 @@ buildPythonPackage {
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
+    wrapt
   ];
 
+  optional-dependencies = {
+    instruments = [ ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-django/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-django/default.nix
index 6697f1ccc6ce..6a158944e554 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-django/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-django/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   buildPythonPackage,
   django,
   hatchling,
@@ -12,7 +13,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-django";
   pyproject = true;
@@ -22,7 +23,6 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
-    django
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-wsgi
@@ -32,13 +32,14 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     asgi = [ opentelemetry-instrumentation-asgi ];
+    instruments = [ django ];
   };
 
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
   ]
-  ++ optional-dependencies.asgi;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.django" ];
 
@@ -46,4 +47,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-django";
     description = "OpenTelemetry Instrumentation for Django";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
index 89b41e5db458..17876a38aa50 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
@@ -13,7 +13,7 @@
   requests,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-fastapi";
   pyproject = true;
@@ -23,7 +23,6 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    fastapi
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-asgi
@@ -31,12 +30,17 @@ buildPythonPackage {
     opentelemetry-util-http
   ];
 
+  optional-dependencies = {
+    instruments = [ fastapi ];
+  };
+
   nativeCheckInputs = [
     httpx
     opentelemetry-test-utils
     pytestCheckHook
     requests
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.instruments;
 
   # FastAPI 0.162 emits native OpenTelemetry spans, breaking these span-count assertions.
   disabledTestPaths = [
@@ -55,4 +59,4 @@ buildPythonPackage {
     description = "OpenTelemetry Instrumentation for fastapi";
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-fastapi";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix
index a625125c5959..403f2ee72ced 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-flask";
   pyproject = true;
@@ -22,7 +22,6 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    flask
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-wsgi
@@ -31,10 +30,15 @@ buildPythonPackage {
     packaging
   ];
 
+  optional-dependencies = {
+    instruments = [ flask ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.instruments;
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.flask" ];
 
@@ -42,4 +46,4 @@ buildPythonPackage {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/blob/main/instrumentation/opentelemetry-instrumentation-flask";
     description = "Flask Middleware for OpenTelemetry based on the WSGI middleware";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix
index 4cf08c1aa584..dc416593035c 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-httpx/default.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   buildPythonPackage,
   hatchling,
   httpx,
@@ -11,6 +10,7 @@
   pytestCheckHook,
   pythonOlder,
   respx,
+  wrapt,
 }:
 
 buildPythonPackage {
@@ -23,13 +23,17 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    httpx
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
     opentelemetry-util-http
+    wrapt
   ];
 
+  optional-dependencies = {
+    instruments = [ httpx ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix
index 6e459a895c75..8e45b2d2187e 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-logging/default.nix
@@ -3,6 +3,7 @@
   hatchling,
   opentelemetry-api,
   opentelemetry-instrumentation,
+  opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
   pytest-benchmark,
   pytestCheckHook,
@@ -20,8 +21,13 @@ buildPythonPackage {
   dependencies = [
     opentelemetry-api
     opentelemetry-instrumentation
+    opentelemetry-semantic-conventions
   ];
 
+  optional-dependencies = {
+    instruments = [ ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytest-benchmark
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg/default.nix
index ebdb66e32a67..4ca1b3ed53d6 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg/default.nix
@@ -9,7 +9,7 @@
   psycopg,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-psycopg";
   pyproject = true;
@@ -19,16 +19,20 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    psycopg
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-dbapi
   ];
 
+  optional-dependencies = {
+    instruments = [ psycopg ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.instruments;
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.psycopg" ];
 
@@ -36,4 +40,4 @@ buildPythonPackage {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/opentelemetry-instrumentation-psycopg";
     description = "OpenTelemetry Psycopg Instrumentation";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix
index 807287b6c06e..a90e9275d5fa 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix
@@ -9,7 +9,7 @@
   psycopg2,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-psycopg2";
   pyproject = true;
@@ -19,16 +19,21 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    psycopg2
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-dbapi
   ];
 
+  optional-dependencies = {
+    instruments = [ ];
+    instruments-any = [ psycopg2 ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.instruments-any;
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.psycopg2" ];
 
@@ -36,4 +41,4 @@ buildPythonPackage {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/opentelemetry-instrumentation-psycopg2";
     description = "OpenTelemetry Psycopg Instrumentation";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix
index 6d6fc1f5c0f6..1d121b8bb24f 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-redis/default.nix
@@ -27,16 +27,16 @@ buildPythonPackage {
     wrapt
   ];
 
+  optional-dependencies = {
+    instruments = [ redis ];
+  };
+
   nativeCheckInputs = [
     fakeredis
     opentelemetry-test-utils
     pytestCheckHook
   ];
 
-  optional-dependencies = {
-    instruments = [ redis ];
-  };
-
   pythonImportsCheck = [ "opentelemetry.instrumentation.redis" ];
 
   meta = opentelemetry-instrumentation.meta // {
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
index f482bc846903..b0adcb132702 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-requests/default.nix
@@ -27,9 +27,12 @@ buildPythonPackage {
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
     opentelemetry-util-http
-    requests
   ];
 
+  optional-dependencies = {
+    instruments = [ requests ];
+  };
+
   nativeCheckInputs = [
     httpretty
     mocket
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
index 35a993d187be..4aefd6974385 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlalchemy/default.nix
@@ -13,40 +13,38 @@
   wrapt,
 
   # tests
+  aiosqlite,
   opentelemetry-test-utils,
   pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   inherit (opentelemetry-instrumentation) version src;
   pname = "opentelemetry-instrumentation-sqlalchemy";
   pyproject = true;
 
   sourceRoot = "${opentelemetry-instrumentation.src.name}/instrumentation/opentelemetry-instrumentation-sqlalchemy";
 
-  postPatch = ''
-    sed -i -E 's/sqlalchemy >= 1\.0\.0, < [0-9.]+/sqlalchemy >= 1.0.0/' src/opentelemetry/instrumentation/sqlalchemy/package.py
-  '';
-
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "sqlalchemy"
-  ];
-
   dependencies = [
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
     packaging
-    sqlalchemy
     wrapt
   ];
 
+  optional-dependencies = {
+    instruments = [ sqlalchemy ];
+  };
+
   nativeCheckInputs = [
+    aiosqlite
     opentelemetry-test-utils
     pytestCheckHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.instruments;
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.sqlalchemy" ];
 
@@ -54,4 +52,4 @@ buildPythonPackage {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/instrumentation/opentelemetry-instrumentation-sqlalchemy";
     description = "SQLAlchemy instrumentation for OpenTelemetry";
   };
-}
+})
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
index 5fdbdb75e7cf..8e2c9e6ef440 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-sqlite3/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   hatchling,
+  opentelemetry-api,
   opentelemetry-instrumentation,
   opentelemetry-instrumentation-dbapi,
   opentelemetry-test-utils,
@@ -17,10 +18,15 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
+    opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-dbapi
   ];
 
+  optional-dependencies = {
+    instruments = [ ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
index 2afc92edebf6..f4792e0fedf4 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-system-metrics/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   opentelemetry-instrumentation,
   opentelemetry-api,
+  opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
   psutil,
   pytestCheckHook,
@@ -21,10 +22,15 @@ buildPythonPackage {
 
   dependencies = [
     opentelemetry-instrumentation
+    opentelemetry-semantic-conventions
     opentelemetry-api
     psutil
   ];
 
+  optional-dependencies = {
+    instruments = [ psutil ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix
index 0521aa192c3d..b9f0a962e676 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-threading/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage {
     wrapt
   ];
 
+  optional-dependencies = {
+    instruments = [ ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
index 9bccc9526e6f..53b524fd1c5e 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-urllib3/default.nix
@@ -17,6 +17,7 @@
   # tests
   httpretty,
   mocket,
+  pytest-benchmark,
   opentelemetry-test-utils,
   pytestCheckHook,
   respx,
@@ -35,14 +36,12 @@ buildPythonPackage {
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
-    wrapt
     opentelemetry-util-http
+    wrapt
   ];
 
   optional-dependencies = {
-    instruments = [
-      urllib3
-    ];
+    instruments = [ urllib3 ];
   };
 
   pythonImportsCheck = [ "opentelemetry.instrumentation.urllib3" ];
@@ -51,6 +50,7 @@ buildPythonPackage {
     httpretty
     mocket
     opentelemetry-test-utils
+    pytest-benchmark
     pytestCheckHook
     respx
     urllib3
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix
index 993d6f9d9abd..e90c0fd42e71 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-wsgi/default.nix
@@ -19,12 +19,16 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    opentelemetry-instrumentation
     opentelemetry-api
+    opentelemetry-instrumentation
     opentelemetry-semantic-conventions
     opentelemetry-util-http
   ];
 
+  optional-dependencies = {
+    instruments = [ ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index 83fd84b4be6f..8f3b8c8d1dc1 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
   hatchling,
   opentelemetry-api,
+  opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
   pytestCheckHook,
-  setuptools,
+  packaging,
   wrapt,
 }:
-
 buildPythonPackage (finalAttrs: {
   pname = "opentelemetry-instrumentation";
-  version = "0.64b0";
+  version = "0.67b2";
   pyproject = true;
 
   # To avoid breakage, every package in opentelemetry-python-contrib must inherit this version, src, and meta
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "open-telemetry";
     repo = "opentelemetry-python-contrib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dOcDzJD1xxCN7+Zrn+2mF/gbZjy/XC6uAKDhpfYLf98=";
+    hash = "sha256-GlYP4gsO4snm7yXPbxY1567Qvh5QIMXsLKy4OQfd1eo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/opentelemetry-instrumentation";
@@ -29,7 +29,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     opentelemetry-api
-    setuptools
+    opentelemetry-semantic-conventions
+    packaging
     wrapt
   ];
 
diff --git a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
index 663b87c6c7c2..5ce62d87eb69 100644
--- a/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-propagator-aws-xray/default.nix
@@ -11,8 +11,9 @@
 }:
 
 buildPythonPackage {
-  inherit (opentelemetry-instrumentation) version src;
+  inherit (opentelemetry-instrumentation) src;
   pname = "opentelemetry-propagator-aws-xray";
+  version = "1.1.0.dev";
   pyproject = true;
 
   sourceRoot = "${opentelemetry-instrumentation.src.name}/propagator/opentelemetry-propagator-aws-xray";
diff --git a/pkgs/development/python-modules/opentelemetry-sdk/default.nix b/pkgs/development/python-modules/opentelemetry-sdk/default.nix
index e6999a8f1e54..8c9c897097de 100644
--- a/pkgs/development/python-modules/opentelemetry-sdk/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-sdk/default.nix
@@ -31,8 +31,6 @@ let
       pytestCheckHook
     ];
 
-    disabledTestPaths = [ "tests/performance/benchmarks/" ];
-
     pythonImportsCheck = [ "opentelemetry.sdk" ];
 
     doCheck = false;
