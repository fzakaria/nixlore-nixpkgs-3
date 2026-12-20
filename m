From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.doclang: 0.8.1 -> 0.11.0
Date: Sun, 20 Dec 2026 18:31:32 +0000
Message-ID: <605155.patch.36660c64653f@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/36660c64653f23d96efcd18685a9732e4d39b4d9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220183132.v8l3R3HqKCYfOnAdyGZw1vHAyXhF9Pmq2BdfU1QbKjU@z>

---
 .../python-modules/doclang/default.nix        | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
index 7d19feed6ccf..d747ba2fbe4b 100644
--- a/pkgs/development/python-modules/doclang/default.nix
+++ b/pkgs/development/python-modules/doclang/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "doclang";
-  version = "0.8.1";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "doclang-project";
     repo = "doclang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c/T1igyUVPoK5WC5NjQEHP8fLsNO473bgaAcUjrRiFw=";
+    hash = "sha256-7kmQA8oEXxXqvhKjfTkOO8ADv3DAnNBwMwCJc6rNv7s=";
   };
 
   build-system = [
@@ -51,10 +51,29 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytestCheckHook
     python-docx
-    saxonche
     versionCheckHook
   ];
 
+  # Schematron validation needs saxonche, which is unfree and thus not used for tests
+  disabledTests = [
+    "test_cli_migrate_archive"
+    "test_cli_migrate_from"
+    "test_cli_migrate_json"
+    "test_cli_migrate_prints_document_and_reports_changes"
+    "test_cli_migrate_rejects_invalid_input"
+    "test_cli_migrate_strict_fails_and_lists_changes"
+    "test_cli_migrate_writes_output_file"
+    "test_cli_validate_reports_archive_errors"
+    "test_documentation_xml_snippets_are_valid"
+    "test_validate_valid_document"
+  ];
+
+  disabledTestPaths = [
+    "tests/test_migration.py"
+    "tests/test_packaging.py"
+    "tests/test_validation.py"
+  ];
+
   meta = {
     description = "DocLang spec and reference toolkit";
     homepage = "https://github.com/doclang-project/doclang";
