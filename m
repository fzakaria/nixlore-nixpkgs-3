From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] avahi-tqt (tde): init at R14.0.3
Date: Sun, 18 Sep 2016 02:15:36 +0000
Message-ID: <18715.patch.cb26441fb0e4@nixpkgs.nixlore.dev>
In-Reply-To: <18715@nixpkgs.nixlore.dev>
References: <18715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18715/commits/cb26441fb0e49564ba3348c48e802fb2ee46f7a8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/R14/default.nix             |  1 +
 .../R14/dependencies/avahi-tqt/default.nix    | 31 +++++++++++++++++++
 .../tde/R14/dependencies/tqt3/default.nix     | 19 +++++++-----
 3 files changed, 44 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix

diff --git a/pkgs/desktops/tde/R14/default.nix b/pkgs/desktops/tde/R14/default.nix
index e053f146d366..e683330ff9e6 100644
--- a/pkgs/desktops/tde/R14/default.nix
+++ b/pkgs/desktops/tde/R14/default.nix
@@ -13,4 +13,5 @@ rec {
   dbus-1-tqt = callPackage ./dependencies/dbus-1-tqt { };
   libart-lgpl = callPackage ./dependencies/libart-lgpl { };
   tqca-tls = callPackage ./dependencies/tqca-tls { };
+  avahi-tqt =  callPackage ./dependencies/avahi-tqt { };
 }
diff --git a/pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix b/pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix
new file mode 100644
index 000000000000..850e697f3bca
--- /dev/null
+++ b/pkgs/desktops/tde/R14/dependencies/avahi-tqt/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, pkgconfig, cmake
+, nssmdns, avahi, tde }:
+
+stdenv.mkDerivation rec{
+
+  name = "avahi-tqt-${version}";
+  version = "${majorVer}.${minorVer}";
+  majorVer = "R14";
+  minorVer = "0.3";
+
+  src = fetchurl {
+    url = "mirror://tde/${version}/dependencies/${name}.tar.bz2";
+    sha256 = "1g56mcjg6pqhlljxj6m1b0iv7jg7s22fqjl36r0i7bkgdxz8lbwm";
+  };
+
+  nativeBuildInputs = [ pkgconfig cmake ];
+
+  buildInputs = [ nssmdns avahi tde.tqtinterface ];
+
+  preConfigure = ''
+    cd avahi-tqt
+  '';
+
+  meta = with stdenv.lib;{
+    description = "Avahi TQt bindings";
+    homepage = http://www.trinitydesktop.org;
+    license = licenses.gpl2Plus;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix b/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
index 7d515eb34875..74b4f7389ed7 100644
--- a/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
+++ b/pkgs/desktops/tde/R14/dependencies/tqt3/default.nix
@@ -99,15 +99,17 @@ stdenv.mkDerivation rec {
       then "-L${cups.out}/lib -I${cups.dev}/include"
       else ""}
     ${if mysqlSupport
-      then "-qt-sql-mysql -L${mysql.lib}/lib
-      -I${mysql.lib}/include/mysql"
+      then "-qt-sql-mysql -L${mysql.out}/lib
+      -I${mysql.out}/include/mysql"
       else ""}
     ${if postgresqlSupport
-    then "-qt-sql-psql -L${postgresql.lib}/lib
-    -I${postgresql.out}/include -I${postgresql.out}/include/server"
-    else ""}
-    ${if sqliteSupport then "-qt-sql-sqlite
-      -L${sqlite.out}/lib/sqlite -I${sqlite.dev}/include" else ""}
+     then "-qt-sql-psql -L${postgresql.lib}/lib
+     -I${postgresql.out}/include -I${postgresql.out}/include/server"
+     else ""}
+    ${if sqliteSupport
+      then "-qt-sql-sqlite -L${sqlite.out}/lib/sqlite
+      -I${sqlite.dev}/include"
+      else ""}
     ${if odbcSupport
       then "-qt-sql-odbc -L${unixODBC}/lib -I${unixODBC}/include"
       else ""}
@@ -124,6 +126,9 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  # Workaround for a compilation 'error'
+  hardeningDisable = [ "format" ];
+
   configurePhase = ''
     cd tqt3
     sh configure -prefix $out $configureFlags
