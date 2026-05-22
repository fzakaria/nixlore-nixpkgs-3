From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlite3-to-mysql: fetch upstream patch
Date: Fri, 22 May 2026 08:43:09 +0000
Message-ID: <522957.patch.1f1046b102b7@nixpkgs.nixlore.dev>
In-Reply-To: <522957@nixpkgs.nixlore.dev>
References: <522957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522957/commits/1f1046b102b7fc9daa591e778390de513f250ef6
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes tests with newer SQLAlchemy and sqglot

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 nixos/tests/sqlite3-to-mysql.nix             |  8 +++++++-
 pkgs/by-name/sq/sqlite3-to-mysql/package.nix | 10 ++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/sqlite3-to-mysql.nix b/nixos/tests/sqlite3-to-mysql.nix
index 4c1a40f74148..8b0b116029ad 100644
--- a/nixos/tests/sqlite3-to-mysql.nix
+++ b/nixos/tests/sqlite3-to-mysql.nix
@@ -1,4 +1,10 @@
 { pkgs, lib, ... }:
+let
+  testsSrc = pkgs.applyPatches {
+    src = pkgs.sqlite3-to-mysql.src;
+    patches = pkgs.sqlite3-to-mysql.patches or [ ];
+  };
+in
 
 /*
   This test suite replaces the typical pytestCheckHook function in
@@ -61,7 +67,7 @@
     # invalid_database_user: does not return non-zero exit for some reason
     # test_version: has problems importing sqlite3_to_mysql and determining the version
     machine.succeed(
-         "cd ${pkgs.sqlite3-to-mysql.src} \
+         "cd ${testsSrc} \
           && pytest -v --no-docker -k \"not test_invalid_database_name and not test_invalid_database_user and not test_version\""
     )
   '';
diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
index c52445c45076..b4231696ae62 100644
--- a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
+++ b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
@@ -6,6 +6,7 @@
   testers,
   sqlite3-to-mysql,
   mysql84,
+  fetchpatch2,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -20,6 +21,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-pztm/B9bogIMNSN6P08T6BKAKda+S79k/T3hCubPPBQ=";
   };
 
+  patches = [
+    # https://github.com/techouse/sqlite3-to-mysql/pull/179
+    (fetchpatch2 {
+      url = "https://github.com/techouse/sqlite3-to-mysql/commit/ea2540c84c5eb5e288014d9b4e13c91aa02825ca.diff?full_index=1";
+      hash = "sha256-KYhvqouPZBN0lQGWX9IWrRlc9hDA1E6JoTObU5Wfdyw=";
+    })
+  ];
+
   build-system = with python3Packages; [
     hatchling
   ];
@@ -44,6 +53,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "mysql-connector-python"
+    "sqlglot"
   ];
 
   # tests require a mysql server instance
