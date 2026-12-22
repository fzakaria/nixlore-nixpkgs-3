From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] python3Packages.langsmith: 0.15.0 -> 0.18.3
Date: Tue, 22 Dec 2026 23:11:18 +0000
Message-ID: <606194.patch.69dd73c07950@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/69dd73c079500776e821dab7672819c24628bd09
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231118.YtqNjVCdrd35BXSJ7r2uLgCOA9E99LrgGKPi9YJNhbE@z>

---
 .../python-modules/langsmith/default.nix       | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index fb01ab8b6772..b4e78cabdd1e 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -12,7 +12,8 @@
   anyio,
   distro,
   httpx2,
-  orjson,
+  meteorjson,
+  packaging,
   pydantic,
   requests,
   requests-toolbelt,
@@ -25,9 +26,12 @@
 
   # tests
   cachetools,
+  claude-agent-sdk,
   dataclasses-json,
   multipart,
   openai,
+  opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-http,
   opentelemetry-sdk,
   pyjwt,
   pytest-asyncio,
@@ -41,20 +45,18 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langsmith";
-  version = "0.18.0";
+  version = "0.18.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ta7AE9R4owTIHjmDhFx0iGdx+0pPuFUCMFCEwvXvnh0=";
+    hash = "sha256-626YpYleyXA3YBA9gUQ1Jl0aIt7pqD2rby8JHi31qRw=";
   };
 
   pythonRelaxBuildSystem = [ "hatchling" ];
 
-  pythonRelaxDeps = [ "orjson" ];
-
   build-system = [
     hatchling
     hatch-fancy-pypi-readme
@@ -64,7 +66,8 @@ buildPythonPackage (finalAttrs: {
     anyio
     distro
     httpx2
-    orjson
+    meteorjson
+    packaging
     pydantic
     requests
     requests-toolbelt
@@ -78,9 +81,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     cachetools
+    claude-agent-sdk
     dataclasses-json
     multipart
     openai
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
     opentelemetry-sdk
     pyjwt
     pytest-asyncio
