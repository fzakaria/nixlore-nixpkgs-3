From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pixelmatch: use fetchFromGitHub
Date: Mon, 28 Dec 2026 02:42:41 +0000
Message-ID: <608308.patch.df066e7683ee@nixpkgs.nixlore.dev>
In-Reply-To: <608308@nixpkgs.nixlore.dev>
References: <608308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608308/commits/df066e7683ee2bafc3413e9c598b25dc8e0a47af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pixelmatch/default.nix     | 22 +++++++++----------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pixelmatch/default.nix b/pkgs/development/python-modules/pixelmatch/default.nix
index 0021639a0062..213ff0bcd5c5 100644
--- a/pkgs/development/python-modules/pixelmatch/default.nix
+++ b/pkgs/development/python-modules/pixelmatch/default.nix
@@ -1,24 +1,22 @@
 {
   lib,
   buildPythonPackage,
-  fetchgit,
+  fetchFromGitHub,
   pillow,
   poetry-core,
   pytestCheckHook,
   pytest-benchmark,
 }:
-let
-  owner = "whtsky";
-  repo = "pixelmatch-py";
-in
-buildPythonPackage rec {
+
+buildPythonPackage (finalAttrs: {
   pname = "pixelmatch";
   version = "0.4.0";
   pyproject = true;
 
-  src = fetchgit {
-    url = "https://github.com/whtsky/pixelmatch-py.git";
-    tag = "v${version}";
+  src = fetchFromGitHub {
+    owner = "whtsky";
+    repo = "pixelmatch-py";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tl1y8SASS8XR3ix4DLvwi5OoIs73oxYOF9Z90jPIU4o=";
     fetchLFS = true;
   };
@@ -36,10 +34,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pixelmatch" ];
 
   meta = {
-    description = "A pixel-level image comparison library";
+    description = "Pixel-level image comparison library";
     homepage = "https://github.com/whtsky/pixelmatch-py";
-    changelog = "https://github.com/whtsky/pixelmatch-py/tree/v${version}#changelog";
+    changelog = "https://github.com/whtsky/pixelmatch-py/tree/${finalAttrs.src.tag}#changelog";
     license = lib.licenses.isc;
     teams = [ lib.teams.geospatial ];
   };
-}
+})
