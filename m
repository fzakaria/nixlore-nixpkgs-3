From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] odbc: begin generalizing over different driver managers
Date: Wed, 07 Dec 2016 01:13:00 +0000
Message-ID: <20960.patch.8cb830f037d3@nixpkgs.nixlore.dev>
In-Reply-To: <20960@nixpkgs.nixlore.dev>
References: <20960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20960/commits/8cb830f037d3fb5bc2f8d2826317aa069161684b
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ODBC drivers are managed by driver managers. Driver managers provide the same
ABI, but driver’s shared objects need to have their dm’s .so baked in.

The nixos module is changed to allow choosing between the older unixODBC dm and
libiodbc. The drivers are then compiled with the correct references.

Additionally, this adds the non-free mssql driver (too many changes, it’s hard
to put in a separate commit).
---
 nixos/modules/config/unix-odbc-drivers.nix    |  79 ++++++++--
 .../libraries/libiodbc/default.nix            |  23 ---
 .../libraries/odbc/libiodbc/default.nix       |  44 ++++++
 .../libraries/odbc/msodbcsql/default.nix      |  56 ++++++++
 .../libraries/odbc/odbc-drivers.nix           |   7 +
 .../libraries/odbc/unixODBC-drivers.nix       | 135 ++++++++++++++++++
 .../libraries/odbc/unixODBC/default.nix       |  20 +++
 .../libraries/unixODBC/default.nix            |  20 ---
 .../libraries/unixODBCDrivers/default.nix     | 130 -----------------
 pkgs/top-level/all-packages.nix               |  10 +-
 10 files changed, 340 insertions(+), 184 deletions(-)
 delete mode 100644 pkgs/development/libraries/libiodbc/default.nix
 create mode 100644 pkgs/development/libraries/odbc/libiodbc/default.nix
 create mode 100644 pkgs/development/libraries/odbc/msodbcsql/default.nix
 create mode 100644 pkgs/development/libraries/odbc/odbc-drivers.nix
 create mode 100644 pkgs/development/libraries/odbc/unixODBC-drivers.nix
 create mode 100644 pkgs/development/libraries/odbc/unixODBC/default.nix
 delete mode 100644 pkgs/development/libraries/unixODBC/default.nix
 delete mode 100644 pkgs/development/libraries/unixODBCDrivers/default.nix

diff --git a/nixos/modules/config/unix-odbc-drivers.nix b/nixos/modules/config/unix-odbc-drivers.nix
index 9565a09b3a1e..7dc4f69f64a8 100644
--- a/nixos/modules/config/unix-odbc-drivers.nix
+++ b/nixos/modules/config/unix-odbc-drivers.nix
@@ -6,16 +6,54 @@ with lib;
 # ask the admin to add a driver.. but it's simple and works
 
 let
-  iniDescription = pkg: ''
-    [${pkg.fancyName}]
-    Description = ${pkg.meta.description}
-    Driver = ${pkg}/${pkg.driver}
-  '';
+  cfg = config.environment.odbc;
+
+  driverManagers = {
+    "libiodbc" = pkgs.libiodbc;
+    "unixODBC" = pkgs.unixODBC;
+  };
+
+  iniDescription = pkg: {
+    "${pkg.fancyName}" = {
+      Description = pkg.meta.description;
+      Driver = "${pkg}/${pkg.driver}";
+    };
+  };
+  toOdbcinstIni = drvs: generators.toINI {}
+    # merge drivers together by fancy name & convert to ini
+    (foldl' mergeAttrs {}
+      (map iniDescription drvs));
 
 in {
   ###### interface
 
   options = {
+    environment.odbc.drivers = mkOption {
+      type = types.listOf types.package;
+      default = [];
+      example = literalExample "with pkgs.odbcDrivers; [ sqlite psql ]";
+      description = ''
+        Specifies ODBC drivers to be registered in
+        <filename>/etc/odbcinst.ini</filename>.
+        Every driver is given the specified <literal>odbcDriverManager</literal>
+        as argument. Drivers in <literal>pkgs.odbcDrivers</literal> are
+        guaranteed to support that interface.
+      '';
+    };
+
+    environment.odbc.driverManager = mkOption {
+      type = types.enum (mapAttrsToList (name: _: name) driverManagers);
+      # this is chosen because libiodbc is actively maintained (2016)
+      default = "libiodbc";
+      description = ''
+        ODBC driver manager to use. This will determine how drivers are
+        built and what interface the user gets for DSN management.
+        The driver manager tooling is put into <literal>systemPackages</literal>.
+      '';
+    };
+
+
+    # deprecated
     environment.unixODBCDrivers = mkOption {
       type = types.listOf types.package;
       default = [];
@@ -31,8 +69,33 @@ in {
 
   ###### implementation
 
-  config = mkIf (config.environment.unixODBCDrivers != []) {
-    environment.etc."odbcinst.ini".text = concatMapStringsSep "\n" iniDescription config.environment.unixODBCDrivers;
-  };
+  config = mkMerge [
+    (mkIf (config.environment.unixODBCDrivers != []) {
+      environment.etc."odbcinst.ini".text =
+        toOdbcinstIni config.environment.unixODBCDrivers;
+    })
+
+    (mkIf (cfg.drivers != []) {
+      environment.etc."odbcinst.ini".text =
+        let drvs' = map (drv: drv.override
+                          # compile drivers with correct driverManager
+                          { odbcDriverManager = cfg.driverManager; }) cfg.drivers;
+        in toOdbcinstIni drvs';
+      # add driver manager tooling to systemPackages
+      environment.systemPackages = [ driverManagers."${cfg.driverManager}" ];
+    })
+
+    # deprecate unixODBCDrivers
+    (mkIf (config.environment.unixODBCDrivers != []) {
+      # deprecated Nov '16
+      warnings = [ "`environment.unixODBCDrivers` is deprecated. Please use `environment.odbc.*` instead." ];
+      assertions = [
+        { assertion = (config.environment.unixODBCDrivers != [])
+            -> ! ((cfg.driverManager != "libiodbc") || (cfg.drivers != []));
+          message = "If you want to use something from `environment.odbc` you can’t use `environment.unixODBCDrivers`.";
+        }
+      ];
+    })
+  ];
 
 }
diff --git a/pkgs/development/libraries/libiodbc/default.nix b/pkgs/development/libraries/libiodbc/default.nix
deleted file mode 100644
index 6f833ec81a92..000000000000
--- a/pkgs/development/libraries/libiodbc/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gtk2, useGTK ? false }:
-
-stdenv.mkDerivation rec {
-  name = "libiodbc-3.52.8";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/iodbc/${name}.tar.gz";
-    sha256 = "16hjb6fcval85gnkgkxfhw4c5h3pgf86awyh8p2bhnnvzc0ma5hq";
-  };
-
-  buildInputs = stdenv.lib.optionals useGTK [ gtk2 pkgconfig ];
-
-  preBuild =
-    ''
-      export NIX_LDFLAGS_BEFORE="-rpath $out/lib"
-    '';
-
-  meta = {
-    description = "iODBC driver manager";
-    homepage = http://www.iodbc.org;
-    platforms = stdenv.lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/odbc/libiodbc/default.nix b/pkgs/development/libraries/odbc/libiodbc/default.nix
new file mode 100644
index 000000000000..20ad7ac3a471
--- /dev/null
+++ b/pkgs/development/libraries/odbc/libiodbc/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchurl, pkgconfig, gtk2, useGTK ? false }:
+
+stdenv.mkDerivation rec {
+  name = "libiodbc-3.52.8";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/iodbc/${name}.tar.gz";
+    sha256 = "16hjb6fcval85gnkgkxfhw4c5h3pgf86awyh8p2bhnnvzc0ma5hq";
+  };
+
+  buildInputs = stdenv.lib.optionals useGTK [ gtk2 pkgconfig ];
+
+  preBuild =
+    ''
+      export NIX_LDFLAGS_BEFORE="-rpath $out/lib"
+    '';
+
+  postInstall = ''
+    pushd $out/lib
+    # we check whether upstream has already moved to linking
+    # libiodbcinst.so to libodbcinst.so
+    # --- START SECTION
+    if [ -e libodbcinst.so ]; then
+      1>2 echo "upstream has linked libodbcinst.so, please remove in the build"
+      exit 1
+    fi
+    ORIG=$(readlink libiodbcinst.so)
+    echo "$ORIG"
+    VER=$(echo "$ORIG" | grep -Po "(\d+.)+$")
+    VER1=$(echo "$VER" | grep -Po "^\d+")
+
+    ln -s "$ORIG" libodbcinst.so
+    ln -s "$ORIG" "libodbcinst.so.$VER"
+    ln -s "$ORIG" "libodbcinst.so.$VER1"
+    popd
+    # --- END SECTION
+  '';
+
+  meta = {
+    description = "iODBC driver manager";
+    homepage = http://www.iodbc.org;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/odbc/msodbcsql/default.nix b/pkgs/development/libraries/odbc/msodbcsql/default.nix
new file mode 100644
index 000000000000..340f3b93565f
--- /dev/null
+++ b/pkgs/development/libraries/odbc/msodbcsql/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, fetchurl, dpkg, runCommand
+, utillinux, glibc, curl, unixODBC, libiodbc, libkrb5, openssl
+, odbcDriverManager ? "libiodbc" # one of "libiodbc" | "unixODBC"
+}:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "msodbcsql-${version}";
+  version = "13.0.1.0";
+
+  src = fetchurl {
+    # this link might change on new ubuntu releases, sorry. :(
+    url = "https://apt-mo.trafficmanager.net/repos/mssql-ubuntu-xenial-release/pool/main/m/msodbcsql/msodbcsql_${version}-1_amd64.deb";
+    sha256 = "0pvp8ckwz0wzdf2c90ii4ccmgw0imf5nh16b6vi5brcnq3nf3y3h";
+  };
+
+  dontBuild = true;
+
+  unpackCmd = "${getBin dpkg}/bin/dpkg-deb --extract $curSrc ./pkg";
+
+  patchPhase = ''
+    sed -e '/Driver=/ s|.*|Driver=lib/libmsodbcsql.so/|' \
+        -i opt/microsoft/msodbcsql/etc/odbcinst.ini
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib
+    mv opt/microsoft/msodbcsql/{etc,share,include} $out
+    # only first two parts of version, like 13.0
+    VER=$(echo ${version} | cut -d'.' -f1,2)
+    mv "opt/microsoft/msodbcsql/lib64/libmsodbcsql-$VER.so.1.0" \
+          $out/lib/libmsodbcsql.so
+    mv usr/share/doc $out/share/doc
+  '';
+
+  postFixup = ''
+    patchelf --set-rpath "${makeLibraryPath
+      ([ stdenv.cc.cc.lib utillinux glibc curl libkrb5 openssl ]
+      ++ (if odbcDriverManager == "unixODBC" then [ unixODBC ] else [ libiodbc ]))}" \
+      $out/lib/libmsodbcsql.so
+  '';
+
+  passthru = {
+    # for use with ODBC driver managers
+    fancyName = "Microsoft ODBC Driver 13 for SQL Server";
+    driver = "lib/libmsodbcsql.so";
+  };
+
+  meta = {
+    description = "ODBC access to SQL Server, Azure SQL Database and Azure SQL DW";
+    license = licenses.unfree;
+    homepage = "https://www.microsoft.com/en-us/download/details.aspx?id=28160";
+    maintainer = [ maintainers.profpatsch ];
+  };
+}
diff --git a/pkgs/development/libraries/odbc/odbc-drivers.nix b/pkgs/development/libraries/odbc/odbc-drivers.nix
new file mode 100644
index 000000000000..8025147664b8
--- /dev/null
+++ b/pkgs/development/libraries/odbc/odbc-drivers.nix
@@ -0,0 +1,7 @@
+{ callPackage }:
+
+# TODO make other drivers from unixODBCDrivers agnostic about
+# the driver manager and import them here
+{
+  mssql = callPackage ./msodbcsql { odbcDriverManager = "libiodbc"; };
+}
diff --git a/pkgs/development/libraries/odbc/unixODBC-drivers.nix b/pkgs/development/libraries/odbc/unixODBC-drivers.nix
new file mode 100644
index 000000000000..e8820a448c43
--- /dev/null
+++ b/pkgs/development/libraries/odbc/unixODBC-drivers.nix
@@ -0,0 +1,135 @@
+{ fetchurl, stdenv, unixODBC, cmake, postgresql, mysql55, mariadb, sqlite, zlib, libxml2 }:
+
+# I haven't done any parameter tweaking.. So the defaults provided here might be bad
+
+# TODO: Move into a packageset for generic driver backends and deprecate
+# unixODBCDrivers
+
+{
+  psql = stdenv.mkDerivation rec {
+    name = "psqlodbc-${version}";
+    version = "09.05.0210";
+
+    src = fetchurl {
+      url = "http://ftp.postgresql.org/pub/odbc/versions/src/${name}.tar.gz";
+      sha256 = "0317zrxaiy209xzcc6b5sz6hsyiv4zm74iikp91rgz7z3ll4n4dc";
+    };
+
+    buildInputs = [ unixODBC postgresql ];
+
+    passthru = {
+      fancyName = "PostgreSQL";
+      driver = "lib/psqlodbcw.so";
+    };
+
+    meta = with stdenv.lib; {
+      description = "Official PostgreSQL ODBC Driver";
+      homepage =  https://odbc.postgresql.org/;
+      license = licenses.lgpl2;
+      platforms = platforms.linux;
+    };
+  };
+
+  mariadb = stdenv.mkDerivation rec {
+    name = "mariadb-connector-odbc-${version}";
+    version = "2.0.10";
+
+    src = fetchurl {
+      url = "https://downloads.mariadb.org/interstitial/connector-odbc-${version}/src/${name}-ga-src.tar.gz";
+      sha256 = "0b6ximy0dg0xhqbrm1l7pn8hjapgpmddi67kh54h6i9cq9hqfdvz";
+    };
+
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [ unixODBC mariadb.lib ];
+
+    cmakeFlags = [
+      "-DMARIADB_INCLUDE_DIR=${mariadb.lib}/include/mysql"
+    ];
+
+    preConfigure = ''
+      sed -i \
+        -e 's,mariadb_config,mysql_config,g' \
+        -e 's,libmariadbclient,libmysqlclient,g' \
+        cmake/FindMariaDB.cmake
+    '';
+
+    passthru = {
+      fancyName = "MariaDB";
+      driver = "lib/libmyodbc3-3.51.12.so";
+    };
+
+    meta = with stdenv.lib; {
+      description = "MariaDB ODBC database driver";
+      homepage =  https://downloads.mariadb.org/connector-odbc/;
+      license = licenses.gpl2;
+      platforms = platforms.linux;
+      broken = true;
+    };
+  };
+
+  mysql = stdenv.mkDerivation rec {
+    name = "mysql-connector-odbc-${version}";
+    majorVersion = "5.3";
+    version = "${majorVersion}.6";
+
+    src = fetchurl {
+      url = "https://dev.mysql.com/get/Downloads/Connector-ODBC/${majorVersion}/${name}-src.tar.gz";
+      sha256 = "1smi4z49i4zm7cmykjkwlxxzqvn7myngsw5bc35z6gqxmi8c55xr";
+    };
+
+    nativeBuildInputs = [ cmake ];
+    buildInputs = [ unixODBC mysql55 ];
+
+    cmakeFlags = [ "-DWITH_UNIXODBC=1" ];
+
+    passthru = {
+      fancyName = "MySQL";
+      driver = "lib/libmyodbc3-3.51.12.so";
+    };
+
+    meta = with stdenv.lib; {
+      description = "MariaDB ODBC database driver";
+      homepage = https://dev.mysql.com/downloads/connector/odbc/;
+      license = licenses.gpl2;
+      platforms = platforms.linux;
+      broken = true;
+    };
+  };
+
+  sqlite = stdenv.mkDerivation rec {
+    name = "sqlite-connector-odbc-${version}";
+    version = "0.9993";
+
+    src = fetchurl {
+      url = "http://www.ch-werner.de/sqliteodbc/sqliteodbc-${version}.tar.gz";
+      sha256 = "0dgsj28sc7f7aprmdd0n5a1rmcx6pv7170c8dfjl0x1qsjxim6hs";
+    };
+
+    buildInputs = [ unixODBC sqlite zlib libxml2 ];
+
+    configureFlags = [ "--with-odbc=${unixODBC}" ];
+
+    installTargets = [ "install-3" ];
+
+    # move libraries to $out/lib where they're expected to be
+    postInstall = ''
+      mkdir -p "$out/lib"
+      mv "$out"/*.* "$out/lib"
+    '';
+
+    passthru = {
+      fancyName = "SQLite";
+      driver = "lib/libsqlite3odbc.so";
+    };
+
+    meta = with stdenv.lib; {
+      description = "ODBC driver for SQLite";
+      homepage = http://www.ch-werner.de/sqliteodbc;
+      license = licenses.bsd2;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ vlstill ];
+    };
+  };
+
+  mssql = callPackage ./msodbcsql { odbcDriverManager = "unixODBC"; };
+}
diff --git a/pkgs/development/libraries/odbc/unixODBC/default.nix b/pkgs/development/libraries/odbc/unixODBC/default.nix
new file mode 100644
index 000000000000..99ab8a056162
--- /dev/null
+++ b/pkgs/development/libraries/odbc/unixODBC/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "unixODBC-${version}";
+  version = "2.3.4";
+
+  src = fetchurl {
+    url = "ftp://ftp.unixodbc.org/pub/unixODBC/${name}.tar.gz";
+    sha256 = "0f8y88rcc2akjvjv5y66yx7k0ms9h1s0vbcfy25j93didflhj59f";
+  };
+
+  configureFlags = [ "--disable-gui" "--sysconfdir=/etc" ];
+
+  meta = with stdenv.lib; {
+    description = "ODBC driver manager for Unix";
+    homepage = http://www.unixodbc.org/;
+    license = licenses.lgpl2;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/unixODBC/default.nix b/pkgs/development/libraries/unixODBC/default.nix
deleted file mode 100644
index 99ab8a056162..000000000000
--- a/pkgs/development/libraries/unixODBC/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  name = "unixODBC-${version}";
-  version = "2.3.4";
-
-  src = fetchurl {
-    url = "ftp://ftp.unixodbc.org/pub/unixODBC/${name}.tar.gz";
-    sha256 = "0f8y88rcc2akjvjv5y66yx7k0ms9h1s0vbcfy25j93didflhj59f";
-  };
-
-  configureFlags = [ "--disable-gui" "--sysconfdir=/etc" ];
-
-  meta = with stdenv.lib; {
-    description = "ODBC driver manager for Unix";
-    homepage = http://www.unixodbc.org/;
-    license = licenses.lgpl2;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
deleted file mode 100644
index 233fdd902541..000000000000
--- a/pkgs/development/libraries/unixODBCDrivers/default.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{ fetchurl, stdenv, unixODBC, cmake, postgresql, mysql55, mariadb, sqlite, zlib, libxml2 }:
-
-# I haven't done any parameter tweaking.. So the defaults provided here might be bad
-
-{
-  psql = stdenv.mkDerivation rec {
-    name = "psqlodbc-${version}";
-    version = "09.05.0210";
-
-    src = fetchurl {
-      url = "http://ftp.postgresql.org/pub/odbc/versions/src/${name}.tar.gz";
-      sha256 = "0317zrxaiy209xzcc6b5sz6hsyiv4zm74iikp91rgz7z3ll4n4dc";
-    };
-
-    buildInputs = [ unixODBC postgresql ];
-
-    passthru = {
-      fancyName = "PostgreSQL";
-      driver = "lib/psqlodbcw.so";
-    };
-
-    meta = with stdenv.lib; {
-      description = "Official PostgreSQL ODBC Driver";
-      homepage =  https://odbc.postgresql.org/;
-      license = licenses.lgpl2;
-      platforms = platforms.linux;
-    };
-  };
-
-  mariadb = stdenv.mkDerivation rec {
-    name = "mariadb-connector-odbc-${version}";
-    version = "2.0.10";
-
-    src = fetchurl {
-      url = "https://downloads.mariadb.org/interstitial/connector-odbc-${version}/src/${name}-ga-src.tar.gz";
-      sha256 = "0b6ximy0dg0xhqbrm1l7pn8hjapgpmddi67kh54h6i9cq9hqfdvz";
-    };
-
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [ unixODBC mariadb.lib ];
-
-    cmakeFlags = [
-      "-DMARIADB_INCLUDE_DIR=${mariadb.lib}/include/mysql"
-    ];
-
-    preConfigure = ''
-      sed -i \
-        -e 's,mariadb_config,mysql_config,g' \
-        -e 's,libmariadbclient,libmysqlclient,g' \
-        cmake/FindMariaDB.cmake
-    '';
-
-    passthru = {
-      fancyName = "MariaDB";
-      driver = "lib/libmyodbc3-3.51.12.so";
-    };
-
-    meta = with stdenv.lib; {
-      description = "MariaDB ODBC database driver";
-      homepage =  https://downloads.mariadb.org/connector-odbc/;
-      license = licenses.gpl2;
-      platforms = platforms.linux;
-      broken = true;
-    };
-  };
-
-  mysql = stdenv.mkDerivation rec {
-    name = "mysql-connector-odbc-${version}";
-    majorVersion = "5.3";
-    version = "${majorVersion}.6";
-
-    src = fetchurl {
-      url = "https://dev.mysql.com/get/Downloads/Connector-ODBC/${majorVersion}/${name}-src.tar.gz";
-      sha256 = "1smi4z49i4zm7cmykjkwlxxzqvn7myngsw5bc35z6gqxmi8c55xr";
-    };
-
-    nativeBuildInputs = [ cmake ];
-    buildInputs = [ unixODBC mysql55 ];
-
-    cmakeFlags = [ "-DWITH_UNIXODBC=1" ];
-
-    passthru = {
-      fancyName = "MySQL";
-      driver = "lib/libmyodbc3-3.51.12.so";
-    };
-
-    meta = with stdenv.lib; {
-      description = "MariaDB ODBC database driver";
-      homepage = https://dev.mysql.com/downloads/connector/odbc/;
-      license = licenses.gpl2;
-      platforms = platforms.linux;
-      broken = true;
-    };
-  };
-
-  sqlite = stdenv.mkDerivation rec {
-    name = "sqlite-connector-odbc-${version}";
-    version = "0.9993";
- 
-    src = fetchurl {
-      url = "http://www.ch-werner.de/sqliteodbc/sqliteodbc-${version}.tar.gz";
-      sha256 = "0dgsj28sc7f7aprmdd0n5a1rmcx6pv7170c8dfjl0x1qsjxim6hs";
-    };
- 
-    buildInputs = [ unixODBC sqlite zlib libxml2 ];
- 
-    configureFlags = [ "--with-odbc=${unixODBC}" ];
- 
-    installTargets = [ "install-3" ];
-
-    # move libraries to $out/lib where they're expected to be
-    postInstall = ''
-      mkdir -p "$out/lib"
-      mv "$out"/*.* "$out/lib"
-    '';
- 
-    passthru = {
-      fancyName = "SQLite";
-      driver = "lib/libsqlite3odbc.so";
-    };
-
-    meta = with stdenv.lib; {
-      description = "ODBC driver for SQLite";
-      homepage = http://www.ch-werner.de/sqliteodbc;
-      license = licenses.bsd2;
-      platforms = platforms.linux;
-      maintainers = with maintainers; [ vlstill ];
-    };
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93a045522245..5b235e5634e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7972,7 +7972,8 @@ in
   libindicator-gtk2 = callPackage ../development/libraries/libindicator { gtkVersion = "2"; };
   libindicator-gtk3 = callPackage ../development/libraries/libindicator { gtkVersion = "3"; };
 
-  libiodbc = callPackage ../development/libraries/libiodbc {
+  # for drivers, see `odbcDrivers`
+  libiodbc = callPackage ../development/libraries/odbc/libiodbc {
     useGTK = config.libiodbc.gtk or false;
   };
 
@@ -8724,6 +8725,9 @@ in
 
   ocl-icd = callPackage ../development/libraries/ocl-icd { };
 
+  odbcDrivers = recurseIntoAttrs
+    (callPackage ../development/libraries/odbc/odbc-drivers.nix { });
+
   ode = callPackage ../development/libraries/ode { };
 
   ogre = callPackage ../development/libraries/ogre {};
@@ -9451,9 +9455,9 @@ in
 
   tsocks = callPackage ../development/libraries/tsocks { };
 
-  unixODBC = callPackage ../development/libraries/unixODBC { };
+  unixODBC = callPackage ../development/libraries/odbc/unixODBC { };
 
-  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers {});
+  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/odbc/unixODBC-drivers.nix {});
 
   urt = callPackage ../development/libraries/urt { };
 
