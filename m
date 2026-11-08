From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.opentelemetry-instrumentation: 0.66b2 -> 0.67b2
Date: Sun, 08 Nov 2026 23:00:00 +0000
Message-ID: <585167.patch.bdc6b2e6d348@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/bdc6b2e6d34846f07d17073d125aabefcb592704
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-python-contrib/compare/v0.66b2...v0.67b2

Changelog: https://github.com/open-telemetry/opentelemetry-python-contrib/releases/tag/vv0.67b2
---
 .../default.nix                                       |  5 ++++-
 .../opentelemetry-instrumentation-asgi/default.nix    |  9 +++++++--
 .../opentelemetry-instrumentation-celery/default.nix  |  4 ----
 .../opentelemetry-instrumentation-dbapi/default.nix   |  6 ++++++
 .../opentelemetry-instrumentation-django/default.nix  |  5 ++++-
 .../opentelemetry-instrumentation-fastapi/default.nix |  5 ++++-
 .../opentelemetry-instrumentation-flask/default.nix   |  5 ++++-
 .../opentelemetry-instrumentation-httpx/default.nix   |  8 ++++++--
 .../opentelemetry-instrumentation-logging/default.nix |  6 ++++++
 .../opentelemetry-instrumentation-psycopg/default.nix |  5 ++++-
 .../default.nix                                       |  6 +++++-
 .../opentelemetry-instrumentation/default.nix         | 11 ++++++-----
 12 files changed, 56 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
index 0e21bdd1ca71..b8d8ede0c618 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
@@ -21,7 +21,6 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    aiohttp
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
@@ -29,6 +28,10 @@ buildPythonPackage {
     wrapt
   ];
 
+  optional-dependencies = {
+    instruments = [ aiohttp ];
+  };
+
   # missing https://github.com/ezequielramos/http-server-mock
   # which looks unmaintained
   doCheck = false;
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
index 422778056522..91d5ac06b7dc 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
@@ -8,6 +8,7 @@
   opentelemetry-test-utils,
   opentelemetry-util-http,
   pytestCheckHook,
+  wrapt,
 }:
 
 buildPythonPackage {
@@ -20,13 +21,17 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    asgiref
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
index fdfce885ae01..810b81c191df 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
@@ -1,12 +1,10 @@
 {
-  lib,
   buildPythonPackage,
   hatchling,
   opentelemetry-api,
   opentelemetry-instrumentation,
   opentelemetry-semantic-conventions,
   opentelemetry-test-utils,
-  billiard,
   celery,
   pytestCheckHook,
 }:
@@ -21,8 +19,6 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    billiard
-    celery
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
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
index 6697f1ccc6ce..b15ef01e6201 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-django/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-django/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
-    django
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-wsgi
@@ -30,6 +29,10 @@ buildPythonPackage rec {
     opentelemetry-util-http
   ];
 
+  optional-dependencies = {
+    instruments = [ django ];
+  };
+
   optional-dependencies = {
     asgi = [ opentelemetry-instrumentation-asgi ];
   };
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
index 89b41e5db458..88c9311e6415 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-fastapi/default.nix
@@ -23,7 +23,6 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    fastapi
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-asgi
@@ -31,6 +30,10 @@ buildPythonPackage {
     opentelemetry-util-http
   ];
 
+  optional-dependencies = {
+    instruments = [ fastapi ];
+  };
+
   nativeCheckInputs = [
     httpx
     opentelemetry-test-utils
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix
index a625125c5959..2beba12d8cef 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-flask/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    flask
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-instrumentation-wsgi
@@ -31,6 +30,10 @@ buildPythonPackage {
     packaging
   ];
 
+  optional-dependencies = {
+    instruments = [ flask ];
+  };
+
   nativeCheckInputs = [
     opentelemetry-test-utils
     pytestCheckHook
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
index ebdb66e32a67..11b892cf5aeb 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg/default.nix
@@ -19,12 +19,15 @@ buildPythonPackage {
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
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix
index 807287b6c06e..90c87ef495c2 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-psycopg2/default.nix
@@ -19,12 +19,16 @@ buildPythonPackage {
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
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index 5f7bff7c4a63..8f3b8c8d1dc1 100644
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
-  version = "0.66b2";
+  version = "0.67b2";
   pyproject = true;
 
   # To avoid breakage, every package in opentelemetry-python-contrib must inherit this version, src, and meta
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "open-telemetry";
     repo = "opentelemetry-python-contrib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HGFhu+OcdFIYtrsv7ChGovLimaG+a1WM6rUtB+kxOUo=";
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
 
