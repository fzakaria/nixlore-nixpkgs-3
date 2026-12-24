From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fastapi: 0.162.0 -> 0.168.4
Date: Thu, 24 Dec 2026 00:58:52 +0000
Message-ID: <606723.patch.ffc05c4fc50d@nixpkgs.nixlore.dev>
In-Reply-To: <606723@nixpkgs.nixlore.dev>
References: <606723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606723/commits/ffc05c4fc50dda27afceb154153093a4bf02a703
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-155328.
---
 .../python-modules/fastapi/default.nix           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index da5ff57c451f..e04369c306e4 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -8,6 +8,7 @@
 
   # dependencies
   annotated-doc,
+  anyio,
   opentelemetry-api,
   starlette,
   pydantic,
@@ -16,11 +17,9 @@
 
   # tests
   a2wsgi,
-  anyio,
   dirty-equals,
   flask,
   gitMinimal,
-  httpx2,
   inline-snapshot,
   logfire,
   pwdlib,
@@ -28,11 +27,13 @@
   pytest-xdist,
   pytest-timeout,
   pytestCheckHook,
+  python-slugify,
   sentry-sdk,
 
   # optional-dependencies
   fastapi-cli,
   httpx,
+  httpx2,
   jinja2,
   itsdangerous,
   python-multipart,
@@ -47,14 +48,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastapi";
-  version = "0.162.0";
+  version = "0.168.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastapi";
     repo = "fastapi";
     tag = finalAttrs.version;
-    hash = "sha256-SGTilW+Y6KZ+xHHdpeZbL3dFX5WfecD5yPDmX+K0UA8=";
+    hash = "sha256-MjXVx4FIF6ntlIETCQ7ROOUso2oaq0gZ9P969F34zC4=";
   };
 
   postPatch = ''
@@ -66,6 +67,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     annotated-doc
+    anyio
     opentelemetry-api
     starlette
     pydantic
@@ -86,6 +88,7 @@ buildPythonPackage (finalAttrs: {
       common = [
         fastapi-cli
         httpx
+        httpx2
         jinja2
         python-multipart
         email-validator
@@ -93,13 +96,13 @@ buildPythonPackage (finalAttrs: {
         pydantic-settings
         pydantic-extra-types
       ]
+      ++ opentelemetry
       ++ uvicorn.optional-dependencies.standard;
     in
     {
       inherit opentelemetry;
       all =
         common
-        ++ opentelemetry
         ++ fastapi-cli.optional-dependencies.standard
         ++ [
           itsdangerous
@@ -113,11 +116,9 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     a2wsgi
-    anyio
     dirty-equals
     flask
     gitMinimal
-    httpx2
     inline-snapshot
     logfire
     pwdlib
@@ -125,6 +126,7 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
     pytest-xdist
     pytest-timeout
+    python-slugify
     sentry-sdk
   ]
   ++ anyio.optional-dependencies.trio
