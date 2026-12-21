From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] mssql_jdbc: modernize
Date: Mon, 21 Dec 2026 08:32:57 +0000
Message-ID: <605385.patch.d7ae2f305a48@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/d7ae2f305a484c61bc5edf0bb99af8cebacf83c2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ms/mssql_jdbc/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ms/mssql_jdbc/package.nix b/pkgs/by-name/ms/mssql_jdbc/package.nix
index 619b154fd9a2..5a539bb8f058 100644
--- a/pkgs/by-name/ms/mssql_jdbc/package.nix
+++ b/pkgs/by-name/ms/mssql_jdbc/package.nix
@@ -4,13 +4,16 @@
   fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mssql-jdbc";
   version = "13.6.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/mssql-jdbc-${version}.jre8.jar";
-    sha256 = "sha256-hOLrcTeK8muu5FfLPHXxLSJ4x2mOqX8ELgzDUX4jQOs=";
+    url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${finalAttrs.version}/mssql-jdbc-${finalAttrs.version}.jre8.jar";
+    hash = "sha256-hOLrcTeK8muu5FfLPHXxLSJ4x2mOqX8ELgzDUX4jQOs=";
   };
 
   dontUnpack = true;
@@ -25,8 +28,10 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    description = "Microsoft JDBC Driver for SQL Server";
+    homepage = "https://github.com/Microsoft/mssql-jdbc";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
   };
-}
+})
