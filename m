From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ovoenergy: 3.0.2 -> 3.0.3
Date: Thu, 24 Dec 2026 20:34:49 +0000
Message-ID: <607026.patch.e619d0ce8417@nixpkgs.nixlore.dev>
In-Reply-To: <607026@nixpkgs.nixlore.dev>
References: <607026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607026/commits/e619d0ce8417eab5e8f8d0ed5308258b5dd41bc3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/timmo001/ovoenergy/releases/tag/3.0.3
---
 .../python-modules/ovoenergy/default.nix           | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/ovoenergy/default.nix b/pkgs/development/python-modules/ovoenergy/default.nix
index 2303a97ebd9a..b74a493665c9 100644
--- a/pkgs/development/python-modules/ovoenergy/default.nix
+++ b/pkgs/development/python-modules/ovoenergy/default.nix
@@ -10,16 +10,16 @@
   typer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ovoenergy";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "timmo001";
     repo = "ovoenergy";
-    tag = version;
-    hash = "sha256-oWJxpiC83C/ghs/Ik8+DrPWtP/j5jWEZ3+9Nqg4ARKU=";
+    tag = finalAttrs.version;
+    hash = "sha256-xtqIrhJJ1Zuhva/AQ7B05rtYGqx+ohAXVONolWqwNzY=";
   };
 
   postPatch = ''
@@ -27,6 +27,8 @@ buildPythonPackage rec {
       --replace-fail .dev0 ""
   '';
 
+  pythonRelaxDeps = [ "typer" ];
+
   build-system = [
     incremental
     setuptools
@@ -49,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python client for getting data from OVO's API";
     homepage = "https://github.com/timmo001/ovoenergy";
-    changelog = "https://github.com/timmo001/ovoenergy/releases/tag/${src.tag}";
+    changelog = "https://github.com/timmo001/ovoenergy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
