From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] python3Packages.langsmith: 0.15.0 -> 0.18.2
Date: Tue, 22 Dec 2026 23:11:18 +0000
Message-ID: <606194.patch.7b99c2aaae71@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/7b99c2aaae7140f647b49b189a37c244e851de58
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langsmith/default.nix       | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index 29ddb94d86fd..feffd4dd0539 100644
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
@@ -41,22 +45,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langsmith";
-  version = "0.18.0";
+  version = "0.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ta7AE9R4owTIHjmDhFx0iGdx+0pPuFUCMFCEwvXvnh0=";
+    hash = "sha256-Kv4T/EQSxGTi6kAUJYfMW/6QiLdN9aQ+NzoSoTOzHPk=";
   };
 
   postPatch = ''
     sed -i -E 's/"hatchling==[^"]+"/"hatchling"/' pyproject.toml
   '';
 
-  pythonRelaxDeps = [ "orjson" ];
-
   build-system = [
     hatchling
     hatch-fancy-pypi-readme
@@ -66,7 +68,8 @@ buildPythonPackage (finalAttrs: {
     anyio
     distro
     httpx2
-    orjson
+    meteorjson
+    packaging
     pydantic
     requests
     requests-toolbelt
@@ -80,9 +83,12 @@ buildPythonPackage (finalAttrs: {
 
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
