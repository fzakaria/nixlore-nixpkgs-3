From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] python3Packages.langsmith: 0.15.0 -> 0.18.2
Date: Tue, 22 Dec 2026 23:11:18 +0000
Message-ID: <606194.patch.d26cb2ffad8d@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/d26cb2ffad8da1c08f3ce071cf172442d1af6276
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231118.Oq9FHKvh89YJqyZuuMKtyLsG5sMxGy3zB_O8qTnWvmk@z>

---
 .../python-modules/langsmith/default.nix      | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index db3c417f3486..10c65ec0f055 100644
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
-  version = "0.15.0";
+  version = "0.18.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N5dv7flAHrXJea8rfYkXLz0NeOpdL1BvBzcDvB1Bq9c=";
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
@@ -117,6 +123,10 @@ buildPythonPackage (finalAttrs: {
 
     # "Invalid http_client" argument
     "test_session_write_uses_v1"
+
+    # Patches the OTLP exporter's internal _client attribute, which is not
+    # present with nixpkgs' opentelemetry-exporter-otlp-proto-http 1.43.0
+    "test_default_size_audio_fits_one_otlp_request"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # flaky (timing sensitive)
