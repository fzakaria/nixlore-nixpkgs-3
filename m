From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urwid-readline: 0.15.1 -> 0.17.0
Date: Fri, 18 Dec 2026 23:32:31 +0000
Message-ID: <604447.patch.fc1492176a8f@nixpkgs.nixlore.dev>
In-Reply-To: <604447@nixpkgs.nixlore.dev>
References: <604447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604447/commits/fc1492176a8fe0ef41eb19e44adf27ebd6b08367
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rr-/urwid_readline/compare/0.15.1...0.17.0

Changelog: https://github.com/rr-/urwid_readline/blob/0.17.0/CHANGELOG.md
---
 .../python-modules/urwid-readline/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/urwid-readline/default.nix b/pkgs/development/python-modules/urwid-readline/default.nix
index 2debaea3a8e0..a0344d5efda8 100644
--- a/pkgs/development/python-modules/urwid-readline/default.nix
+++ b/pkgs/development/python-modules/urwid-readline/default.nix
@@ -2,29 +2,29 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  uv-build,
   urwid,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "urwid-readline";
-  version = "0.15.1";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rr-";
     repo = "urwid_readline";
-    tag = version;
-    hash = "sha256-HiMMLzVE/Qw/PR7LXACyfzblxrGYrbMoi3/e/QzqF34=";
+    tag = finalAttrs.version;
+    hash = "sha256-px/him33nRoIn1uNRubttR5txQcyOAhjyfnWuYYR2B0=";
   };
 
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'version="0.15"' 'version="${version}"'
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.13.7,<0.14' uv_build
   '';
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [ urwid ];
 
@@ -33,9 +33,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
+    changelog = "https://github.com/rr-/urwid_readline/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Textbox edit widget for urwid that supports readline shortcuts";
     homepage = "https://github.com/rr-/urwid_readline";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
