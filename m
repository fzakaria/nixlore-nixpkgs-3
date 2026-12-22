From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] python3Packages.langchain-mongodb: 0.12.1 -> 0.12.2
Date: Tue, 22 Dec 2026 23:11:34 +0000
Message-ID: <606194.patch.650804299ef0@nixpkgs.nixlore.dev>
In-Reply-To: <606194@nixpkgs.nixlore.dev>
References: <606194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606194/commits/650804299ef00bc53cd1289434c1d63ea10c0848
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222231134.mEyMPN3b6cOVuyb2fU8JP0EMWEKaQzlETlipZU9qnPw@z>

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
