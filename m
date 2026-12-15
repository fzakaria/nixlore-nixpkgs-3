From: "Albin Parou" <nixpkgs@parou.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diesel-cli: add mariadb support
Date: Tue, 15 Dec 2026 12:49:30 +0000
Message-ID: <602758.patch.43e823c4261f@nixpkgs.nixlore.dev>
In-Reply-To: <602758@nixpkgs.nixlore.dev>
References: <602758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602758/commits/43e823c4261fb533ee49a5a71508e388173502b2
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli/package.nix b/pkgs/by-name/di/diesel-cli/package.nix
index d552d8277a75..b9b59e1d4347 100644
--- a/pkgs/by-name/di/diesel-cli/package.nix
+++ b/pkgs/by-name/di/diesel-cli/package.nix
@@ -15,14 +15,20 @@
   sqliteSupport ? true,
   postgresqlSupport ? true,
   mysqlSupport ? true,
+  mariadbSupport ? true,
 }:
 
 assert lib.assertMsg (lib.elem true [
   postgresqlSupport
   mysqlSupport
+  mariadbSupport
   sqliteSupport
 ]) "support for at least one database must be enabled";
 
+let
+  # the mariadb backend links the same client library as the mysql one
+  mysqlClientSupport = mysqlSupport || mariadbSupport;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diesel-cli";
   version = "2.4.1";
@@ -47,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optional sqliteSupport sqlite
   ++ lib.optional postgresqlSupport libpq
-  ++ lib.optionals mysqlSupport [
+  ++ lib.optionals mysqlClientSupport [
     libmysqlclient
     zlib
   ];
@@ -56,7 +62,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures =
     lib.optional sqliteSupport "sqlite"
     ++ lib.optional postgresqlSupport "postgres"
-    ++ lib.optional mysqlSupport "mysql";
+    ++ lib.optional mysqlSupport "mysql"
+    ++ lib.optional mariadbSupport "mariadb";
 
   checkFlags = [
     # all of these require a live database to be running
@@ -87,7 +94,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Fix the build with mariadb, which otherwise shows "error adding symbols:
   # DSO missing from command line" errors for libz and libssl.
-  env.NIX_LDFLAGS = lib.optionalString mysqlSupport "-lz -lssl -lcrypto";
+  env.NIX_LDFLAGS = lib.optionalString mysqlClientSupport "-lz -lssl -lcrypto";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
