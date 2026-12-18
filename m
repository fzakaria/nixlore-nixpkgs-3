From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyreqwest: 0.16.0 -> 0.17.0
Date: Fri, 18 Dec 2026 22:31:54 +0000
Message-ID: <604432.patch.967db05fb6aa@nixpkgs.nixlore.dev>
In-Reply-To: <604432@nixpkgs.nixlore.dev>
References: <604432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604432/commits/967db05fb6aab583f80403aff914728f1767ec90
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218223154.iK9kJsLXgMGhfKwjn-7D5elTBg4cqOQ0TFGL1Wf4728@z>

Diff: https://github.com/MarkusSintonen/pyreqwest/compare/v0.16.0...v0.17.0

Changelog: https://github.com/MarkusSintonen/pyreqwest/releases/tag/v0.17.0
---
 pkgs/development/python-modules/pyreqwest/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyreqwest/default.nix b/pkgs/development/python-modules/pyreqwest/default.nix
index dcc1d550518a..ecf000e79de9 100644
--- a/pkgs/development/python-modules/pyreqwest/default.nix
+++ b/pkgs/development/python-modules/pyreqwest/default.nix
@@ -23,19 +23,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyreqwest";
-  version = "0.16.0";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MarkusSintonen";
     repo = "pyreqwest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1r+4ndq5da/wdQmwaJ7Tsp38BipjBaNJAvr94ze6FjE=";
+    hash = "sha256-RTOrDEZqd3EMgqPgk1xi5Ht/as8FhvdK1UIZ/SO4P3U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-kFgIQSBj6Z6d8KTZsH6mIa33xexn0YYx3ijTy3IqnNE=";
+    hash = "sha256-G21os2Z4BL+cOAyIfcMQJiOrFkBRppPtHHIhMqpyYWw=";
   };
 
   build-system = [
@@ -74,6 +74,8 @@ buildPythonPackage (finalAttrs: {
     "test_assert_called_regex_matchers_display"
   ];
 
+  pytestFlags = [ "-vvv" ];
+
   disabledTestPaths = [
     # requires a running Docker daemon
     "tests/test_examples.py"
