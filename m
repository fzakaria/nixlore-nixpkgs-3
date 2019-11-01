From: "Josh Moller-Mara" <jmm@cns.nyu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.RMariaDB: Fix build
Date: Fri, 01 Nov 2019 09:19:09 +0000
Message-ID: <72413.patch.bf9c4ad361e2@nixpkgs.nixlore.dev>
In-Reply-To: <72413@nixpkgs.nixlore.dev>
References: <72413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72413/commits/bf9c4ad361e21e7b46f0ea18eccf3c0308c40949
X-GitHub-Login: mm--
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue #62412 reported that the configure script was not running.
It needed `patchShebangs` as well as the `mariadb.connector-c.dev` library.
---
 pkgs/development/r-modules/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3881c742e84b..02e866d4034e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -325,6 +325,7 @@ let
     rmatio = [ pkgs.zlib.dev ];
     Rmpfr = [ pkgs.gmp pkgs.mpfr.dev ];
     Rmpi = [ pkgs.openmpi ];
+    RMariaDB = [ pkgs.mariadb.connector-c.dev ];
     RMySQL = [ pkgs.zlib pkgs.mysql.connector-c.dev pkgs.openssl.dev ];
     RNetCDF = [ pkgs.netcdf pkgs.udunits ];
     RODBCext = [ pkgs.libiodbc ];
@@ -812,6 +813,12 @@ let
       LIBAPPARMOR_HOME = pkgs.libapparmor;
     });
 
+    RMariaDB = old.RMariaDB.overrideDerivation (attrs: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
+    });
+
     RMySQL = old.RMySQL.overrideDerivation (attrs: {
       preConfigure = ''
         patchShebangs configure
