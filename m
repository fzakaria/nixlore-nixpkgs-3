From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svg2tikz: 3.3.6 -> 3.4.0
Date: Wed, 16 Dec 2026 17:14:22 +0000
Message-ID: <603282.patch.d75e357c2681@nixpkgs.nixlore.dev>
In-Reply-To: <603282@nixpkgs.nixlore.dev>
References: <603282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603282/commits/d75e357c26818046456b52e52fe45f59e3c3ca55
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xyz2tex/svg2tikz/compare/v3.3.6...v3.4.0

Changelog: https://github.com/xyz2tex/svg2tikz/blob/v3.4.0/CHANGELOG.md
---
 .../python-modules/svg2tikz/default.nix        | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/svg2tikz/default.nix b/pkgs/development/python-modules/svg2tikz/default.nix
index fff0d19ad32e..b8c872798b96 100644
--- a/pkgs/development/python-modules/svg2tikz/default.nix
+++ b/pkgs/development/python-modules/svg2tikz/default.nix
@@ -1,8 +1,9 @@
 {
   lib,
   buildPythonPackage,
+  coreutils,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   inkex,
   lxml,
   pygobject3,
@@ -11,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "svg2tikz";
-  version = "3.3.6";
+  version = "3.4.0";
 
   pyproject = true;
 
@@ -19,11 +20,16 @@ buildPythonPackage (finalAttrs: {
     owner = "xyz2tex";
     repo = "svg2tikz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0Bp+nr/jlu9eJqMQOlBwsmr468qUgxJqgLK2VDNT9yY=";
+    hash = "sha256-JU0UYI/CbDCmpjc+FGqNHI7acePIig92Iu2vQmT8T9E=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/test_clipboard.py \
+      --replace-fail /bin/cat '${lib.getExe' coreutils "cat"}'
+  '';
+
   build-system = [
-    poetry-core
+    hatchling
   ];
 
   dependencies = [
@@ -38,7 +44,9 @@ buildPythonPackage (finalAttrs: {
     "pygobject"
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "svg2tikz" ];
 
