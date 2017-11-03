From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetds: add openssl support
Date: Fri, 03 Nov 2017 02:46:23 +0000
Message-ID: <31171.patch.27f2e61f1d64@nixpkgs.nixlore.dev>
In-Reply-To: <31171@nixpkgs.nixlore.dev>
References: <31171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31171/commits/27f2e61f1d6479a86118978325e1b855be4a05ca
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freetds/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/freetds/default.nix b/pkgs/development/libraries/freetds/default.nix
index 2e06c3bbec78..9b81bada8c7e 100644
--- a/pkgs/development/libraries/freetds/default.nix
+++ b/pkgs/development/libraries/freetds/default.nix
@@ -1,7 +1,10 @@
 { stdenv, fetchurl
-, odbcSupport ? false, unixODBC ? null }:
+, odbcSupport ? false, unixODBC ? null
+, sslSupport ? true, openssl ? null
+}:
 
 assert odbcSupport -> unixODBC != null;
+assert sslSupport -> openssl != null;
 
 stdenv.mkDerivation rec {
   name = "freetds-0.91";
@@ -13,9 +16,14 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  buildInputs = stdenv.lib.optional odbcSupport [ unixODBC ];
+  buildInputs =
+    stdenv.lib.optional odbcSupport [ unixODBC ] ++
+    stdenv.lib.optional sslSupport [ openssl.dev ];
 
-  configureFlags = stdenv.lib.optionalString odbcSupport "--with-odbc=${unixODBC}";
+  configureFlags = stdenv.lib.concatStringsSep " " (
+    stdenv.lib.optional odbcSupport "--with-odbc=${unixODBC}" ++
+    stdenv.lib.optional sslSupport "--with-openssl=${openssl.dev}"
+  );
 
   doDist = true;
 
