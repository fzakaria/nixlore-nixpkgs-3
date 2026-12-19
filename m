From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.shiny: 1.9.0 -> 1.11.0
Date: Sat, 19 Dec 2026 23:27:34 +0000
Message-ID: <604849.patch.02ea238010c0@nixpkgs.nixlore.dev>
In-Reply-To: <604849@nixpkgs.nixlore.dev>
References: <604849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604849/commits/02ea238010c08f4b62d0b641b4ce22e639dd0d7d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/posit-dev/py-shiny/compare/v1.9.0...v1.11.0

Changelog: https://github.com/posit-dev/py-shiny/blob/v1.11.0/CHANGELOG.md
---
 .../development/python-modules/shiny/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 19d345ac8e31..9e3f8b769617 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -15,9 +15,9 @@
   linkify-it-py,
   markdown-it-py,
   mdit-py-plugins,
+  meteorjson,
   narwhals,
   opentelemetry-api,
-  orjson,
   packaging,
   platformdirs,
   prompt-toolkit,
@@ -33,13 +33,15 @@
   # tests
   anthropic,
   cacert,
-  google-generativeai,
+  faicons,
+  jinja2,
   langchain-core,
   ollama,
   openai,
   opentelemetry-sdk,
   pandas,
   polars,
+  pyarrow,
   pytest-asyncio,
   pytest-playwright,
   pytest-rerunfailures,
@@ -49,14 +51,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "shiny";
-  version = "1.9.0";
+  version = "1.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "posit-dev";
     repo = "py-shiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KhjMAfpvkEmgOEiW8fL+zPLKC5LXYtZ0bA7eK89dFlc=";
+    hash = "sha256-qcjCIxyjPSyhNGhGjFZtOyJxqkbDl9jyYxPzwjlAUT8=";
   };
 
   build-system = [
@@ -71,9 +73,9 @@ buildPythonPackage (finalAttrs: {
     linkify-it-py
     markdown-it-py
     mdit-py-plugins
+    meteorjson
     narwhals
     opentelemetry-api
-    orjson
     packaging
     platformdirs
     prompt-toolkit
@@ -99,13 +101,15 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     anthropic
-    google-generativeai
+    faicons
+    jinja2
     langchain-core
     ollama
     openai
     opentelemetry-sdk
     pandas
     polars
+    pyarrow
     pytest-asyncio
     pytest-playwright
     pytest-rerunfailures
