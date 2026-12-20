From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] disabled saxonche unfree tests ?
Date: Sun, 20 Dec 2026 18:31:33 +0000
Message-ID: <605155.patch.05d0a3135bed@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/05d0a3135bed4cb3f132d73956736fbfadc36893
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/doclang/default.nix        | 21 ++++++++++++++++++-
 .../python-modules/docling-core/default.nix   |  2 --
 2 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/doclang/default.nix b/pkgs/development/python-modules/doclang/default.nix
index adcf6387c669..d747ba2fbe4b 100644
--- a/pkgs/development/python-modules/doclang/default.nix
+++ b/pkgs/development/python-modules/doclang/default.nix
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
diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index d069a29bc344..f84132cb0820 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -31,7 +31,6 @@
   jsondiff,
   opencv-python-headless,
   pytestCheckHook,
-  saxonche,
   universal-pathlib,
 }:
 
@@ -87,7 +86,6 @@ buildPythonPackage (finalAttrs: {
     # reference files are generated with it: https://github.com/docling-project/docling-core/pull/562
     opencv-python-headless
     pytestCheckHook
-    saxonche
     universal-pathlib
   ];
 
