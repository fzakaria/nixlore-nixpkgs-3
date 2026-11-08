From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.opentelemetry-instrumentation: 0.66b2 -> 0.67b2
Date: Sun, 08 Nov 2026 23:00:00 +0000
Message-ID: <585167.patch.eadad0c2e310@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167/commits/eadad0c2e3100235a8f4cbabdfb824e37bd0027f
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-telemetry/opentelemetry-python-contrib/compare/v0.66b2...v0.67b2

Changelog: https://github.com/open-telemetry/opentelemetry-python-contrib/releases/tag/vv0.67b2
---
 .../default.nix                                 |  2 +-
 .../default.nix                                 |  6 ++++--
 .../default.nix                                 |  8 +-------
 .../opentelemetry-instrumentation/default.nix   | 17 +++++++++--------
 4 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
index 0e21bdd1ca71..3abe2eb24ef3 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-aiohttp-client/default.nix
@@ -21,13 +21,13 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    aiohttp
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
     opentelemetry-util-http
     wrapt
   ];
+  optional-dependencies.instruments = [ aiohttp ];
 
   # missing https://github.com/ezequielramos/http-server-mock
   # which looks unmaintained
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
index 422778056522..180b4750a488 100644
--- a/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-instrumentation-asgi/default.nix
@@ -8,6 +8,7 @@
   opentelemetry-test-utils,
   opentelemetry-util-http,
   pytestCheckHook,
+  wrapt,
 }:
 
 buildPythonPackage {
@@ -20,12 +21,13 @@ buildPythonPackage {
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
+  optional-dependencies.instruments = [ asgiref ];
 
   nativeCheckInputs = [
     opentelemetry-test-utils
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation-celery/default.nix
index fdfce885ae01..6894fdd7672f 100644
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
@@ -21,16 +19,12 @@ buildPythonPackage {
   build-system = [ hatchling ];
 
   dependencies = [
-    billiard
-    celery
     opentelemetry-api
     opentelemetry-instrumentation
     opentelemetry-semantic-conventions
   ];
 
-  optional-dependencies = {
-    instruments = [ celery ];
-  };
+  optional-dependencies.instruments = [ celery ];
 
   nativeCheckInputs = [
     opentelemetry-test-utils
diff --git a/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix b/pkgs/development/python-modules/opentelemetry-instrumentation/default.nix
index 5f7bff7c4a63..e5e82160e95c 100644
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
@@ -20,16 +20,17 @@ buildPythonPackage (finalAttrs: {
     owner = "open-telemetry";
     repo = "opentelemetry-python-contrib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HGFhu+OcdFIYtrsv7ChGovLimaG+a1WM6rUtB+kxOUo=";
+    hash = "sha256-GlYP4gsO4snm7yXPbxY1567Qvh5QIMXsLKy4OQfd1eo=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/opentelemetry-instrumentation";
 
-  build-system = [ hatchling ];
+  build-system = [hatchling];
 
   dependencies = [
     opentelemetry-api
-    setuptools
+    opentelemetry-semantic-conventions
+    packaging
     wrapt
   ];
 
@@ -38,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "opentelemetry.instrumentation" ];
+  pythonImportsCheck = ["opentelemetry.instrumentation"];
 
   disabledTests = [
     # bootstrap: error: argument -a/--action: invalid choice: 'pipenv' (choose from install, requirements)
@@ -55,6 +56,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/open-telemetry/opentelemetry-python-contrib/tree/main/opentelemetry-instrumentation";
     changelog = "https://github.com/open-telemetry/opentelemetry-python-contrib/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.natsukium ];
+    maintainers = [lib.maintainers.natsukium];
   };
 })
