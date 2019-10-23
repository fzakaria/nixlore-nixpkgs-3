From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mariadb-connector-c: reduce closure size
Date: Wed, 23 Oct 2019 20:54:14 +0000
Message-ID: <71860.patch.905b0cd4a1c8@nixpkgs.nixlore.dev>
In-Reply-To: <71860@nixpkgs.nixlore.dev>
References: <71860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71860/commits/905b0cd4a1c84672a60d5e5abf163eded88d2e4f
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index af344d637217..4fcc5a741c43 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -1,11 +1,9 @@
-{ stdenv, fetchurl, cmake
+{ stdenv, lib, fetchurl, cmake
 , curl, openssl, zlib
 , libiconv
 , version, sha256, ...
 }:
 
-with stdenv.lib;
-
 stdenv.mkDerivation {
   pname = "mariadb-connector-c";
   inherit version;
@@ -26,13 +24,12 @@ stdenv.mkDerivation {
   ];
 
   # The cmake setup-hook uses $out/lib by default, this is not the case here.
-  preConfigure = optionalString stdenv.isDarwin ''
+  preConfigure = lib.optionalString stdenv.isDarwin ''
     cmakeFlagsArray+=("-DCMAKE_INSTALL_NAME_DIR=$out/lib/mariadb")
   '';
 
   nativeBuildInputs = [ cmake ];
-  propagatedBuildInputs = [ curl openssl zlib ];
-  buildInputs = [ libiconv ];
+  buildInputs = [ libiconv curl openssl zlib ];
 
   enableParallelBuilding = true;
 
@@ -43,7 +40,7 @@ stdenv.mkDerivation {
     ln -sv mariadb_version.h $out/include/mariadb/mysql_version.h
   '';
 
-  meta = {
+  meta = with lib; {
     description = "Client library that can be used to connect to MySQL or MariaDB";
     license = licenses.lgpl21;
     maintainers = with maintainers; [ globin ];
