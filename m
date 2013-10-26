From: "Vladimir Still" <xstill@fi.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] unixODBCDrivers: Bind sqlite driver to sqliteodbc experssion.
Date: Sat, 26 Oct 2013 21:19:53 +0000
Message-ID: <1122.patch.9f2f1139f859@nixpkgs.nixlore.dev>
In-Reply-To: <1122@nixpkgs.nixlore.dev>
References: <1122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1122/commits/9f2f1139f85956ab1755968506d1634b4f9a9c04
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/unixODBCDrivers/default.nix     | 29 +++++--------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
index 421843b27372..8c6ca0b7e7d5 100644
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ b/pkgs/development/libraries/unixODBCDrivers/default.nix
@@ -78,26 +78,13 @@ args : with args;
       "FileUsage       = 3\n ";
  };
  sqlite = rec {
-    deriv = stdenv.mkDerivation {
-      name = "sqlite-connector-odbc-3.51.12";
-      src = fetchurl {
-        url = http://www.ch-werner.de/sqliteodbc/sqliteodbc-0.70.tar.gz;
-        sha256 = "0ysyqdqkxqcqxrxgi15cbrzia9z6yalim5c88faad85bwanx4db8";
-      };
-      configureFlags = "--with-sqlite3=${sqlite} --with-odbc=${unixODBC}";
-      postInstall = ''mkdir lib; mv $out/* lib; mv lib $out'';
-      buildInputs = [libtool zlib sqlite];
-      meta = { 
-        description = "sqlite odbc connector, install using configuration.nix";
-        homepage = http://www.ch-werner.de/sqliteodbc/html/index.html;
-        license = "BSD";
-      };
-    };
-    ini =
-      "[SQLite]\n" +
-      "Description     = SQLite ODBC Driver\n" +
-      "Driver          = ${deriv}/lib/libsqlite3odbc.so\n" +
-      "Setup           = ${deriv}/lib/libsqlite3odbc.so\n" +
-      "Threading       = 2\n";
+    deriv = (import ../sqliteodbc { inherit stdenv fetchurl unixODBC sqlite; });
+    ini = ''
+      [SQLite]
+      Description     = SQLite ODBC Driver
+      Driver          = ${deriv}/lib/libsqlite3odbc.so
+      Setup           = ${deriv}/lib/libsqlite3odbc.so
+      Threading       = 2
+    '';
  };
 }
