From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prefect: 3.9.5 -> 3.9.9
Date: Sat, 26 Dec 2026 08:03:09 +0000
Message-ID: <607549.patch.510c0fd0f736@nixpkgs.nixlore.dev>
In-Reply-To: <607549@nixpkgs.nixlore.dev>
References: <607549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607549/commits/510c0fd0f7366deb2939634b7033e48dba06e9a2
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226080309.CJBxdKgQMUqniH1xh5anIJsxrqAecacD7aRzNdxbUUc@z>

---
 .../python-modules/prefect/default.nix        | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 197d426a3d7a..a93780903e6e 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -5,7 +5,6 @@
   nixosTests,
   nix-update-script,
   pytestCheckHook,
-  pythonAtLeast,
   pythonOlder,
   writableTmpDirAsHomeHook,
   writeShellScriptBin,
@@ -19,6 +18,7 @@
   asyncpg,
   boto3,
   cachetools,
+  certifi,
   click,
   cloudpickle,
   coolname,
@@ -49,7 +49,6 @@
   opentelemetry-instrumentation-system-metrics,
   opentelemetry-sdk,
   opentelemetry-test-utils,
-  orjson,
   packaging,
   pathspec,
   pendulum,
@@ -70,10 +69,10 @@
   pytz,
   pyyaml,
   readchar,
+  redis,
   respx,
   rfc3339-validator,
   rich,
-  ruamel-yaml-clib,
   ruamel-yaml,
   semver,
   sniffio,
@@ -92,14 +91,14 @@
 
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
@@ -116,10 +115,8 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pythonRelaxDeps = [
-    "apprise"
-    "certifi"
-    "python-slugify"
-    "websockets"
+    "fastapi"
+    "python-dateutil"
   ];
 
   nativeBuildInputs = [
@@ -148,12 +145,14 @@ buildPythonPackage (finalAttrs: {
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
@@ -167,7 +166,6 @@ buildPythonPackage (finalAttrs: {
     jsonpatch
     jsonschema
     opentelemetry-api
-    orjson
     packaging
     pathspec
     pluggy
@@ -183,7 +181,6 @@ buildPythonPackage (finalAttrs: {
     rfc3339-validator
     rich
     ruamel-yaml
-    ruamel-yaml-clib
     semver
     sniffio
     starlette
@@ -195,7 +192,9 @@ buildPythonPackage (finalAttrs: {
   ++ sqlalchemy.optional-dependencies.asyncio
   ++ httpx.optional-dependencies.http2
   ++ lib.optional (pythonOlder "3.13") pendulum
-  ++ lib.optional (pythonAtLeast "3.13") whenever;
+  ++ [ whenever ];
+
+  pythonImportsCheck = [ "prefect" ];
 
   optional-dependencies = {
     aws = [
