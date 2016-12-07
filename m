From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] odbc: adjust odbcDrivers interface & add unixODBC-MSSQL
Date: Wed, 07 Dec 2016 01:13:01 +0000
Message-ID: <20960.patch.a9f03c7a0db4@nixpkgs.nixlore.dev>
In-Reply-To: <20960@nixpkgs.nixlore.dev>
References: <20960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20960/commits/a9f03c7a0db4d05ee12993fd9ff270149d8bca07
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odbcDrivers now take a string describing the driver manager and the driver
manager itself.
The string is for them to check whether they are called with a driver manager
supported by them and throw a warning if not.

We also add the Microsoft variant of unixODBC that should be more compatible
with the mssql driver.
---
 nixos/modules/config/unix-odbc-drivers.nix    | 56 ++++++++++---------
 .../libraries/odbc/msodbcsql/default.nix      | 10 ++--
 .../libraries/odbc/odbc-drivers.nix           |  5 +-
 .../libraries/odbc/unixODBC/microsoft.nix     | 26 +++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 66 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/development/libraries/odbc/unixODBC/microsoft.nix

diff --git a/nixos/modules/config/unix-odbc-drivers.nix b/nixos/modules/config/unix-odbc-drivers.nix
index 7dc4f69f64a8..9799f7da19aa 100644
--- a/nixos/modules/config/unix-odbc-drivers.nix
+++ b/nixos/modules/config/unix-odbc-drivers.nix
@@ -11,6 +11,7 @@ let
   driverManagers = {
     "libiodbc" = pkgs.libiodbc;
     "unixODBC" = pkgs.unixODBC;
+    "unixODBC-MSSQL" = pkgs.unixODBC-MSSQL;
   };
 
   iniDescription = pkg: {
@@ -69,33 +70,36 @@ in {
 
   ###### implementation
 
-  config = mkMerge [
-    (mkIf (config.environment.unixODBCDrivers != []) {
-      environment.etc."odbcinst.ini".text =
-        toOdbcinstIni config.environment.unixODBCDrivers;
-    })
+  config =
+    let driverManagerDrv = driverManagers."${cfg.driverManager}";
+    in mkMerge [
+      (mkIf (config.environment.unixODBCDrivers != []) {
+        environment.etc."odbcinst.ini".text =
+          toOdbcinstIni config.environment.unixODBCDrivers;
+      })
 
-    (mkIf (cfg.drivers != []) {
-      environment.etc."odbcinst.ini".text =
-        let drvs' = map (drv: drv.override
-                          # compile drivers with correct driverManager
-                          { odbcDriverManager = cfg.driverManager; }) cfg.drivers;
-        in toOdbcinstIni drvs';
-      # add driver manager tooling to systemPackages
-      environment.systemPackages = [ driverManagers."${cfg.driverManager}" ];
-    })
+      (mkIf (cfg.drivers != []) {
+        environment.etc."odbcinst.ini".text =
+          let drvs' = map (drv: drv.override
+                            # compile drivers with correct driverManager
+                            { odbcDriverManager = cfg.driverManager;
+                              odbcDriverManagerDrv = driverManagerDrv; }) cfg.drivers;
+          in toOdbcinstIni drvs';
+        # add driver manager tooling to systemPackages
+        environment.systemPackages = [ driverManagerDrv ];
+      })
 
-    # deprecate unixODBCDrivers
-    (mkIf (config.environment.unixODBCDrivers != []) {
-      # deprecated Nov '16
-      warnings = [ "`environment.unixODBCDrivers` is deprecated. Please use `environment.odbc.*` instead." ];
-      assertions = [
-        { assertion = (config.environment.unixODBCDrivers != [])
-            -> ! ((cfg.driverManager != "libiodbc") || (cfg.drivers != []));
-          message = "If you want to use something from `environment.odbc` you can’t use `environment.unixODBCDrivers`.";
-        }
-      ];
-    })
-  ];
+      # deprecate unixODBCDrivers
+      (mkIf (config.environment.unixODBCDrivers != []) {
+        # deprecated Nov '16
+        warnings = [ "`environment.unixODBCDrivers` is deprecated. Please use `environment.odbc.*` instead." ];
+        assertions = [
+          { assertion = (config.environment.unixODBCDrivers != [])
+              -> ! ((cfg.driverManager != "libiodbc") || (cfg.drivers != []));
+            message = "If you want to use something from `environment.odbc` you can’t use `environment.unixODBCDrivers`.";
+          }
+        ];
+      })
+    ];
 
 }
diff --git a/pkgs/development/libraries/odbc/msodbcsql/default.nix b/pkgs/development/libraries/odbc/msodbcsql/default.nix
index 340f3b93565f..15cd86866074 100644
--- a/pkgs/development/libraries/odbc/msodbcsql/default.nix
+++ b/pkgs/development/libraries/odbc/msodbcsql/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, fetchurl, dpkg, runCommand
-, utillinux, glibc, curl, unixODBC, libiodbc, libkrb5, openssl
-, odbcDriverManager ? "libiodbc" # one of "libiodbc" | "unixODBC"
+{ stdenv, fetchurl, dpkg, runCommand, binutils
+, utillinux, glibc, curl, unixODBC-MSSQL, libkrb5, openssl
+, odbcDriverManager, odbcDriverManagerDrv ? unixODBC-MSSQL
 }:
 
 with stdenv.lib;
@@ -37,7 +37,9 @@ stdenv.mkDerivation rec {
   postFixup = ''
     patchelf --set-rpath "${makeLibraryPath
       ([ stdenv.cc.cc.lib utillinux glibc curl libkrb5 openssl ]
-      ++ (if odbcDriverManager == "unixODBC" then [ unixODBC ] else [ libiodbc ]))}" \
+      ++ (if odbcDriverManager == "unixODBC-MSSQL" then [ odbcDriverManagerDrv ]
+          else warn "Only unixODBC-MSSQL is supported by msodbcsql, proceed at your own peril"
+            [ odbcDriverManagerDrv ]))}" \
       $out/lib/libmsodbcsql.so
   '';
 
diff --git a/pkgs/development/libraries/odbc/odbc-drivers.nix b/pkgs/development/libraries/odbc/odbc-drivers.nix
index 8025147664b8..ad013bf594af 100644
--- a/pkgs/development/libraries/odbc/odbc-drivers.nix
+++ b/pkgs/development/libraries/odbc/odbc-drivers.nix
@@ -1,7 +1,8 @@
-{ callPackage }:
+{ callPackage, libiodbc, unixODBC, unixODBC-MSSQL }:
 
 # TODO make other drivers from unixODBCDrivers agnostic about
 # the driver manager and import them here
 {
-  mssql = callPackage ./msodbcsql { odbcDriverManager = "libiodbc"; };
+  mssql = callPackage ./msodbcsql { odbcDriverManager = "unixODBC-MSSQL";
+                                    odbcDriverManagerDrv = unixODBC-MSSQL; };
 }
diff --git a/pkgs/development/libraries/odbc/unixODBC/microsoft.nix b/pkgs/development/libraries/odbc/unixODBC/microsoft.nix
new file mode 100644
index 000000000000..234d05fe1443
--- /dev/null
+++ b/pkgs/development/libraries/odbc/unixODBC/microsoft.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "unixODBC-MSSQL-${version}";
+  version = "2.3.4";
+
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "unixODBC-MSSQL";
+    rev = "cb2d51475125c2c1817808dbc02e850bd29af1c0";
+    sha256 = "06qlvjhkjb6d55xsy6yminjarv5cbak8nwk9lvwfs8f4l9xiz6v1";
+  };
+
+  postPatch = ''
+    chmod +x ./configure
+  '';
+
+  configureFlags = [ "--disable-gui" "--sysconfdir=/etc" ];
+
+  meta = with stdenv.lib; {
+    description = "Microsoft fork of the ODBC driver manager for Unix";
+    homepage = http://www.unixodbc.org/;
+    license = licenses.lgpl2;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b235e5634e7..1d73daa89c90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9456,6 +9456,7 @@ in
   tsocks = callPackage ../development/libraries/tsocks { };
 
   unixODBC = callPackage ../development/libraries/odbc/unixODBC { };
+  unixODBC-MSSQL = callPackage ../development/libraries/odbc/unixODBC/microsoft.nix { };
 
   unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/odbc/unixODBC-drivers.nix {});
 
