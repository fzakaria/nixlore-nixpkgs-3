From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docformatter: 1.7.8 -> 1.8.0
Date: Fri, 01 Jan 2027 03:09:39 +0000
Message-ID: <610032.patch.9939743ca090@nixpkgs.nixlore.dev>
In-Reply-To: <610032@nixpkgs.nixlore.dev>
References: <610032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610032/commits/9939743ca090de9fb9a25f6fa1840a969fd79fce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyCQA/docformatter/compare/v1.7.8...v1.8.0

Changelog: https://github.com/PyCQA/docformatter/blob/v1.8.0/CHANGELOG.md
---
 .../python-modules/docformatter/default.nix   |  4 +--
 .../docformatter/test-path.patch              | 36 +++++++++----------
 2 files changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/docformatter/default.nix b/pkgs/development/python-modules/docformatter/default.nix
index 8a1ab1cf8dab..03080264dd27 100644
--- a/pkgs/development/python-modules/docformatter/default.nix
+++ b/pkgs/development/python-modules/docformatter/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "docformatter";
-  version = "1.7.8";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
     repo = "docformatter";
     tag = "v${version}";
-    hash = "sha256-Z1ZW5ljWRDnS2mlAmbQyAcE97nU+PrpKaP1aox3VQtQ=";
+    hash = "sha256-z4DLGrxnKfMcwXP5/PwHwhgnpTrtreWSDQZRMRJ1OkE=";
   };
 
   patches = [ ./test-path.patch ];
diff --git a/pkgs/development/python-modules/docformatter/test-path.patch b/pkgs/development/python-modules/docformatter/test-path.patch
index 2959d84704e8..d71200075b3f 100644
--- a/pkgs/development/python-modules/docformatter/test-path.patch
+++ b/pkgs/development/python-modules/docformatter/test-path.patch
@@ -1,29 +1,25 @@
 diff --git a/tests/conftest.py b/tests/conftest.py
-index 762d246..7f86763 100644
+index cf2d65b..330b308 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -101,21 +101,9 @@ def run_docformatter(arguments, temporary_file):
+@@ -105,19 +105,7 @@ def run_docformatter(arguments, temporary_file):
  
      Return subprocess object.
      """
--    if "DOCFORMATTER_COVERAGE" in os.environ and int(
--        os.environ["DOCFORMATTER_COVERAGE"]
--    ):
--        DOCFORMATTER_COMMAND = [
--            "coverage",
--            "run",
--            "--branch",
--            "--parallel",
--            "--omit=*/site-packages/*",
--            os.environ["VIRTUAL_ENV"] + "/bin/docformatter",
--        ]
--    else:
--        DOCFORMATTER_COMMAND = [
--            os.environ["VIRTUAL_ENV"] + "/bin/docformatter",
--        ]  # pragma: no cover
-+    DOCFORMATTER_COMMAND = [
-+        "@docformatter@"
-+    ]
+-    command = [sys.executable, "-m"]
+-    if int(os.environ.get("DOCFORMATTER_COVERAGE", "0")):
+-        command.extend(
+-            [
+-                "coverage",
+-                "run",
+-                "--branch",
+-                "--parallel",
+-                "--omit=*/site-packages/*",
+-                "-m",
+-            ]
+-        )
+-    command.append("docformatter")
++    command = ["@docformatter@"]
  
      if "-" not in arguments:
          arguments.append(temporary_file)
