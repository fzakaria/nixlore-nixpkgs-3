From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypiserver: 2.4.1 -> 2.4.3
Date: Sat, 19 Dec 2026 23:48:48 +0000
Message-ID: <604854.patch.ca6661cdab58@nixpkgs.nixlore.dev>
In-Reply-To: <604854@nixpkgs.nixlore.dev>
References: <604854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604854/commits/ca6661cdab58acc58e7a233b696563ede3afc040
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pypiserver/pypiserver/compare/v2.4.1...v2.4.3

Changelog: https://github.com/pypiserver/pypiserver/releases/tag/v2.4.3
---
 .../python-modules/pypiserver/default.nix     | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pypiserver/default.nix b/pkgs/development/python-modules/pypiserver/default.nix
index e56f99f32773..dd68c51f1b53 100644
--- a/pkgs/development/python-modules/pypiserver/default.nix
+++ b/pkgs/development/python-modules/pypiserver/default.nix
@@ -1,11 +1,15 @@
 {
   lib,
   buildPythonPackage,
-  distutils,
+  defusedxml,
   fetchFromGitHub,
+  hatchling,
+  legacy-cgi,
+  packaging,
   passlib,
   pip,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   setuptools,
   twine,
@@ -17,29 +21,26 @@
 
 buildPythonPackage rec {
   pname = "pypiserver";
-  version = "2.4.1";
+  version = "2.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypiserver";
     repo = "pypiserver";
     tag = "v${version}";
-    hash = "sha256-nqoAT3g32srJ0c3sGNFQBznLsnymDPUfL7kcON+BP0k=";
+    hash = "sha256-uVCFk5He8qadiMVPNrJObaeEIG+rS+h/PGrCBYeM6G8=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"setuptools-git>=0.3",' ""
-  '';
-
   build-system = [
-    setuptools
+    hatchling
   ];
 
   dependencies = [
-    distutils
+    defusedxml
+    packaging
     pip
   ]
+  ++ lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ]
   ++ lib.optionals (pythonOlder "3.12") [ importlib-resources ];
 
   optional-dependencies = {
