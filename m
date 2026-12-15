From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytest-bdd: 7.1.2 -> 9.0.1
Date: Tue, 15 Dec 2026 21:57:50 +0000
Message-ID: <602972.patch.6650260d18cb@nixpkgs.nixlore.dev>
In-Reply-To: <602972@nixpkgs.nixlore.dev>
References: <602972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602972/commits/6650260d18cbe83d4230b62047a2f1b9238e639b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-bdd/compare/7.1.2...9.0.1

Changelog: https://github.com/pytest-dev/pytest-bdd/blob/9.0.1/CHANGES.rst
---
 .../gherkin-official/default.nix              |  2 +-
 .../python-modules/pytest-bdd/default.nix     | 22 +++++++++++++------
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/gherkin-official/default.nix b/pkgs/development/python-modules/gherkin-official/default.nix
index 71415a570d5f..7366008faee7 100644
--- a/pkgs/development/python-modules/gherkin-official/default.nix
+++ b/pkgs/development/python-modules/gherkin-official/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    changelog = "https://github.com/cucumber/gherkin/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/cucumber/gherkin/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Parser and compiler for the Gherkin language";
     homepage = "https://github.com/cucumber/gherkin/tree/main/python";
     license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/pytest-bdd/default.nix b/pkgs/development/python-modules/pytest-bdd/default.nix
index 4f4c743ba154..67be1a65a5f3 100644
--- a/pkgs/development/python-modules/pytest-bdd/default.nix
+++ b/pkgs/development/python-modules/pytest-bdd/default.nix
@@ -2,40 +2,48 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  gherkin-official,
   mako,
+  packaging,
   parse,
   parse-type,
-  poetry-core,
   pytest,
-  pytest7CheckHook,
+  pytestCheckHook,
   typing-extensions,
+  uv-build,
 }:
 
 buildPythonPackage rec {
   pname = "pytest-bdd";
-  version = "7.1.2";
+  version = "9.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-bdd";
     tag = version;
-    hash = "sha256-PC4VSsUU5qEFp/C/7OTgHINo8wmOo0w2d1Hpe0EnFzE=";
+    hash = "sha256-/Pl3xaomdl5CnvWLZVT0NOgocDuzpeI1jJBQO9i2G5A=";
   };
 
-  build-system = [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.12.13,<0.13.0' uv_build
+  '';
+
+  build-system = [ uv-build ];
 
   buildInputs = [ pytest ];
 
   dependencies = [
+    gherkin-official
     mako
+    packaging
     parse
     parse-type
     typing-extensions
   ];
 
-  # requires an update for pytest 8.4 compat
-  nativeCheckInputs = [ pytest7CheckHook ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   preCheck = ''
     export PATH=$PATH:$out/bin
