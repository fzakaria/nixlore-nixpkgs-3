From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.objexplore: set meta.changelog
Date: Thu, 24 Dec 2026 22:09:05 +0000
Message-ID: <607064.patch.413776450890@nixpkgs.nixlore.dev>
In-Reply-To: <607064@nixpkgs.nixlore.dev>
References: <607064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607064/commits/413776450890c93d3937e1b3300f901522e5a704
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/objexplore/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/objexplore/default.nix b/pkgs/development/python-modules/objexplore/default.nix
index 16d6a062c9da..ad237876ae04 100644
--- a/pkgs/development/python-modules/objexplore/default.nix
+++ b/pkgs/development/python-modules/objexplore/default.nix
@@ -9,7 +9,7 @@
   pandas,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "objexplore";
   version = "1.7.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "kylepollina";
     repo = "objexplore";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-dd4ByjSKikYQuegM0VBECzq87Wi1a5IH3PS3AX4dxVQ=";
   };
 
@@ -52,6 +52,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Terminal UI to interactively inspect and explore Python objects";
+    changelog = "https://github.com/kylepollina/objexplore/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     homepage = "https://github.com/kylepollina/objexplore";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
@@ -59,4 +60,4 @@ buildPythonPackage rec {
       sigmanificient
     ];
   };
-}
+})
