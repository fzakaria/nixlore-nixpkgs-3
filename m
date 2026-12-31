From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-notebook: fix build
Date: Thu, 31 Dec 2026 01:02:36 +0000
Message-ID: <609661.patch.fa3464120296@nixpkgs.nixlore.dev>
In-Reply-To: <609661@nixpkgs.nixlore.dev>
References: <609661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609661/commits/fa346412029692823db1c691b9963ee1274f387a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-notebook/default.nix         | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-notebook/default.nix b/pkgs/development/python-modules/pytest-notebook/default.nix
index 5273c7540626..9f4907b92779 100644
--- a/pkgs/development/python-modules/pytest-notebook/default.nix
+++ b/pkgs/development/python-modules/pytest-notebook/default.nix
@@ -26,7 +26,7 @@
   pythonAtLeast,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-notebook";
   version = "0.10.0";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "chrisjsewell";
     repo = "pytest-notebook";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-LoK0wb7rAbVbgyURCbSfckWvJDef3tPY+7V4YU1IBRU=";
   };
 
@@ -53,6 +53,8 @@ buildPythonPackage rec {
     flit-core
   ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   pythonRelaxDeps = [
     "attrs"
     "nbclient"
@@ -99,10 +101,10 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   meta = {
-    changelog = "https://github.com/chrisjsewell/pytest-notebook/blob/${src.tag}/docs/source/changelog.md";
+    changelog = "https://github.com/chrisjsewell/pytest-notebook/blob/${finalAttrs.src.tag}/docs/source/changelog.md";
     description = "Pytest plugin for regression testing and regenerating Jupyter Notebooks";
     homepage = "https://github.com/chrisjsewell/pytest-notebook";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
