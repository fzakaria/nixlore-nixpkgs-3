From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/53] python3Packages.langchain-mongodb: 0.12.1 -> 0.12.2
Date: Thu, 19 Nov 2026 16:45:15 +0000
Message-ID: <590520.patch.a5ca3c936dda@nixpkgs.nixlore.dev>
In-Reply-To: <590520@nixpkgs.nixlore.dev>
References: <590520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590520/commits/a5ca3c936ddab82e493f32dfe86900aeb3bedf95
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-mongodb/default.nix       | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index d4ff037c9378..59eb39e585bb 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -36,21 +36,24 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-mongodb";
-  version = "0.12.1";
+  version = "0.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
     tag = "libs/langchain-mongodb/v${finalAttrs.version}";
-    hash = "sha256-cRp8wMKKmN9ONn5qJLYd3J+zEShubF49kADBxQCDu3g=";
+    hash = "sha256-BJzGo4Zwb5zb1qo5950YEmJQ36r0/gVAo2JgFc2uDTY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/langchain-mongodb";
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "langchain-core" ];
+  pythonRelaxDeps = [
+    "langchain-core"
+    "pymongo"
+  ];
 
   dependencies = [
     langchain
@@ -82,6 +85,7 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # Expects a MongoDB cluster and are very slow
     "tests/unit_tests/test_index.py"
+    "tests/unit_tests/test_cache.py::test_mongodb_cache"
   ];
 
   pytestFlags = [
