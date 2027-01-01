From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shandy-sqlfmt: rename from sqlfmt
Date: Fri, 01 Jan 2027 20:00:34 +0000
Message-ID: <610261.patch.be5d25266364@nixpkgs.nixlore.dev>
In-Reply-To: <610261@nixpkgs.nixlore.dev>
References: <610261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610261/commits/be5d252663641a76811f59904097a598e8d974d9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix         |  2 +-
 .../python-modules/shandy-sqlfmt/default.nix  | 72 ++++++++++++++++++
 .../python-modules/sqlfmt/default.nix         | 75 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 76 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/development/python-modules/shandy-sqlfmt/default.nix
 delete mode 100644 pkgs/development/python-modules/sqlfmt/default.nix

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 12ab81b65038..f3140770f71d 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -51,7 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       pyperclip
       questionary
       rich-click
-      sqlfmt
+      shandy-sqlfmt
       textual
       textual-fastdatatable
       textual-textarea
diff --git a/pkgs/development/python-modules/shandy-sqlfmt/default.nix b/pkgs/development/python-modules/shandy-sqlfmt/default.nix
new file mode 100644
index 000000000000..60be639a2678
--- /dev/null
+++ b/pkgs/development/python-modules/shandy-sqlfmt/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  click,
+  jinja2,
+  platformdirs,
+  tqdm,
+
+  # optional-dependencies
+  black,
+  gitpython,
+
+  # tests
+  addBinToPathHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "shandy-sqlfmt";
+  version = "0.32.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tconbeer";
+    repo = "sqlfmt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GM+LS1jrt7cCjkjM5T/nJEVRBdTm0Jd4ib+SvCbTAdA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    jinja2
+    platformdirs
+    tqdm
+  ];
+
+  optional-dependencies = {
+    jinjafmt = [ black ];
+    sqlfmt_primer = [ gitpython ];
+  };
+
+  pythonImportsCheck = [ "sqlfmt" ];
+
+  nativeCheckInputs = [
+    addBinToPathHook
+    pytest-asyncio
+    pytestCheckHook
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  meta = {
+    description = "Formatter for dbt SQL files";
+    homepage = "https://github.com/tconbeer/sqlfmt";
+    changelog = "https://github.com/tconbeer/sqlfmt/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pcboy ];
+    mainProgram = "sqlfmt";
+  };
+})
diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
deleted file mode 100644
index 4ee4ff121727..000000000000
--- a/pkgs/development/python-modules/sqlfmt/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  hatchling,
-
-  # dependencies
-  click,
-  jinja2,
-  platformdirs,
-  tqdm,
-
-  # optional-dependencies
-  black,
-  gitpython,
-
-  # tests
-  addBinToPathHook,
-  pytest-asyncio,
-  pytestCheckHook,
-  versionCheckHook,
-  writableTmpDirAsHomeHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "sqlfmt";
-  version = "0.32.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "tconbeer";
-    repo = "sqlfmt";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-GM+LS1jrt7cCjkjM5T/nJEVRBdTm0Jd4ib+SvCbTAdA=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    click
-    jinja2
-    platformdirs
-    tqdm
-  ];
-
-  optional-dependencies = {
-    jinjafmt = [ black ];
-    sqlfmt_primer = [ gitpython ];
-  };
-
-  pythonImportsCheck = [ "sqlfmt" ];
-
-  nativeCheckInputs = [
-    addBinToPathHook
-    pytest-asyncio
-    pytestCheckHook
-    versionCheckHook
-    writableTmpDirAsHomeHook
-  ]
-  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
-
-  # importlib.metadata.PackageNotFoundError: No package metadata was found for sqlfmt
-  dontCheckPythonMetadata = true;
-
-  meta = {
-    description = "Formatter for dbt SQL files";
-    homepage = "https://github.com/tconbeer/sqlfmt";
-    changelog = "https://github.com/tconbeer/sqlfmt/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ pcboy ];
-    mainProgram = "sqlfmt";
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ed6a16ba1d2b..59363873b915 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -822,6 +822,7 @@ mapAliases {
   sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
   sqlalchemy_1_3 = throw "'sqlalchemy_1_3' has been removed because it was actually version 1.4.54"; # added 2026-07-20
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
+  sqlfmt = shandy-sqlfmt; # added 2027-01-01
   stac-validator = warnAlias "'stac-validator' has been renamed to 'stac-valid', following upstream's rename" stac-valid; # Added 2026-11-21
   statistics = throw "'statistics' has been removed because it is unmaintained upstream"; # Added 2026-09-05
   steamship = throw "'steamship' has been removed because it is broken and unmaintained upstream"; # Added 2026-05-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f29e384a5b08..4802b5486f2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19488,6 +19488,8 @@ self: super: with self; {
 
   shamir-mnemonic = callPackage ../development/python-modules/shamir-mnemonic { };
 
+  shandy-sqlfmt = callPackage ../development/python-modules/shandy-sqlfmt { };
+
   shap = callPackage ../development/python-modules/shap { };
 
   shapely = callPackage ../development/python-modules/shapely { };
@@ -20387,8 +20389,6 @@ self: super: with self; {
 
   sqlcipher3-wheels = callPackage ../development/python-modules/sqlcipher3-wheels { };
 
-  sqlfmt = callPackage ../development/python-modules/sqlfmt { };
-
   sqlframe = callPackage ../development/python-modules/sqlframe { };
 
   sqlglot = callPackage ../development/python-modules/sqlglot { };
