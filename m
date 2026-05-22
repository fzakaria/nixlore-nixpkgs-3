From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite3-to-mysql: 2.5.6 -> 2.6.2
Date: Fri, 22 May 2026 08:43:08 +0000
Message-ID: <522957.patch.2a441f461092@nixpkgs.nixlore.dev>
In-Reply-To: <522957@nixpkgs.nixlore.dev>
References: <522957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522957/commits/2a441f461092c52459479e204cdee55bffad6ea8
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260522084308.RiP4LV6Uyi68ws8g9WpUycnfnElhhZ7ZwjSMl16co3o@z>

Changelog: https://github.com/techouse/sqlite3-to-mysql/releases/tag/v2.6.2
Diff: https://github.com/techouse/sqlite3-to-mysql/compare/v2.5.6...v2.6.2

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/sq/sqlite3-to-mysql/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
index 7506be3517c5..67e833621d89 100644
--- a/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
+++ b/pkgs/by-name/sq/sqlite3-to-mysql/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sqlite3-to-mysql";
-  version = "2.5.6";
+  version = "2.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "techouse";
     repo = "sqlite3-to-mysql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6WIGQVZZBWVGP8nr7Gxvd3j9wrt08EcCmb9ljRMkUgc=";
+    hash = "sha256-y+DPfWEbNYP9DAIHxR/d6p+alEzXKLsQS9ulHAnyWoc=";
   };
 
   build-system = with python3Packages; [
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "mysql-connector-python"
+    "sqlglot"
   ];
 
   # tests require a mysql server instance
