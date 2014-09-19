From: "wyvie" <elijahrum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added lua-sqlite3 module
Date: Fri, 19 Sep 2014 09:43:02 +0000
Message-ID: <4164.patch.2d763a98b058@nixpkgs.nixlore.dev>
In-Reply-To: <4164@nixpkgs.nixlore.dev>
References: <4164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4164/commits/2d763a98b058e0e47354532b59ba1e2b96aaba79
X-GitHub-Login: alicerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/luasql.patch           | 39 +++++++++++++++++++
 .../interpreters/lua-5/sqlite3.nix            | 27 +++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/interpreters/lua-5/luasql.patch
 create mode 100644 pkgs/development/interpreters/lua-5/sqlite3.nix

diff --git a/pkgs/development/interpreters/lua-5/luasql.patch b/pkgs/development/interpreters/lua-5/luasql.patch
new file mode 100644
index 000000000000..8102cffe0bd1
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/luasql.patch
@@ -0,0 +1,39 @@
+--- a/config	2014-09-19 13:32:52.356775109 +0400
++++ b/config	2014-09-19 13:33:42.750501633 +0400
+@@ -1,12 +1,12 @@
+ # $Id: config,v 1.10 2008/05/30 17:21:18 tomas Exp $
+ 
+ # Driver (leave uncommented ONLY the line with the name of the driver)
+-T= mysql
++#T= mysql
+ #T= oci8
+ #T= odbc
+ #T= postgres
+ #T= sqlite
+-#T=sqlite3
++T=sqlite3
+ #T=firebird
+ 
+ # Installation directories
+@@ -37,8 +37,8 @@
+ ######## MySQL
+ #DRIVER_LIBS= -L/usr/local/mysql/lib -lmysqlclient -lz
+ #DRIVER_INCS= -I/usr/local/mysql/include
+-DRIVER_LIBS= -L/usr/lib -lmysqlclient -lz
+-DRIVER_INCS= -I/usr/include/mysql
++#DRIVER_LIBS= -L/usr/lib -lmysqlclient -lz
++#DRIVER_INCS= -I/usr/include/mysql
+ ######## Oracle OCI8
+ #DRIVER_LIBS= -L/home/oracle/OraHome1/lib -lz -lclntsh
+ #DRIVER_INCS= -I/home/oracle/OraHome1/rdbms/demo -I/home/oracle/OraHome1/rdbms/public
+@@ -51,8 +51,8 @@
+ #DRIVER_LIBS= -lsqlite
+ #DRIVER_INCS=
+ ######## SQLite3 
+-#DRIVER_LIBS= -L/opt/local/lib -lsqlite3
+-#DRIVER_INCS= -I/opt/local/include
++DRIVER_LIBS= -L/opt/local/lib -lsqlite3
++DRIVER_INCS= -I/opt/local/include
+ ######## ODBC
+ #DRIVER_LIBS= -L/usr/local/lib -lodbc
+ #DRIVER_INCS= -DUNIXODBC -I/usr/local/include
diff --git a/pkgs/development/interpreters/lua-5/sqlite3.nix b/pkgs/development/interpreters/lua-5/sqlite3.nix
new file mode 100644
index 000000000000..188a8c94e96e
--- /dev/null
+++ b/pkgs/development/interpreters/lua-5/sqlite3.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, lua5_1, unzip, sqlite }:
+
+stdenv.mkDerivation rec {
+  version = "2.1.1";
+  name = "lua-sqlite3-${version}";
+  isLibrary = true;
+  src = fetchurl {
+    url = "https://github.com/LuaDist/luasql-sqlite3/archive/2acdb6cb256e63e5b5a0ddd72c4639d8c0feb52d.zip";
+    sha256 = "1yy1n1l1801j48rlf3bhxpxqfgx46ixrs8jxhhbf7x1hn1j4axlv";
+  };
+
+  buildInputs = [ unzip lua5_1 sqlite ];
+
+  preBuild = ''
+    makeFlagsArray=(
+      PREFIX=$out
+      LUA_LIBDIR="$out/lib/lua/${lua5_1.luaversion}"
+      LUA_INC="-I${lua5_1}/include");
+  '';
+
+  patches = [ ./luasql.patch ];
+
+  meta = {
+    homepage = "https://github.com/LuaDist/luasql-sqlite3";
+    hydraPlatforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb4c48148b67..096802647cd4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3698,6 +3698,7 @@ let
   lua5_expat = callPackage ../development/interpreters/lua-5/expat.nix {};
   lua5_filesystem = callPackage ../development/interpreters/lua-5/filesystem.nix {};
   lua51_filesystem = lua5_filesystem.override { lua5=lua5_1; };
+  lua51_sqlite3 = callPackage ../development/interpreters/lua-5/sqlite3.nix {};
   lua5_sec = callPackage ../development/interpreters/lua-5/sec.nix { };
 
   luarocks = callPackage ../development/tools/misc/luarocks {
