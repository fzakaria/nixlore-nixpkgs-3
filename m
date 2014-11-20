From: "Oliver Charles" <ollie@ocharles.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] opentsdb: Upgrade to 2.1.0-RC1
Date: Thu, 20 Nov 2014 15:07:01 +0000
Message-ID: <5064.patch.cc12c5957988@nixpkgs.nixlore.dev>
In-Reply-To: <5064@nixpkgs.nixlore.dev>
References: <5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5064/commits/cc12c5957988592e8199c3f40063a8b1a15d45fb
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/opentsdb.nix |  7 ++++++-
 pkgs/tools/misc/opentsdb/default.nix          | 17 +++++++++++------
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/databases/opentsdb.nix b/nixos/modules/services/databases/opentsdb.nix
index 93980dc7b124..dce2d1936418 100644
--- a/nixos/modules/services/databases/opentsdb.nix
+++ b/nixos/modules/services/databases/opentsdb.nix
@@ -5,6 +5,10 @@ with lib;
 let
   cfg = config.services.opentsdb;
 
+  configFile = pkgs.writeText "opentsdb.conf" ''
+    tsd.core.auto_create_metrics = true
+  '';
+
 in {
 
   ###### interface
@@ -68,12 +72,13 @@ in {
       requires = [ "hbase.service" ];
 
       environment.JAVA_HOME = "${pkgs.jre}";
+      path = [ pkgs.gnuplot ];
 
       serviceConfig = {
         PermissionsStartOnly = true;
         User = cfg.user;
         Group = cfg.group;
-        ExecStart = "${cfg.package}/bin/tsdb tsd --staticroot=${cfg.package}/share/opentsdb/static --cachedir=/tmp/opentsdb --port=${toString cfg.port}";
+        ExecStart = "${cfg.package}/bin/tsdb tsd --staticroot=${cfg.package}/share/opentsdb/static --cachedir=/tmp/opentsdb --port=${toString cfg.port} --config=${configFile}";
       };
     };
 
diff --git a/pkgs/tools/misc/opentsdb/default.nix b/pkgs/tools/misc/opentsdb/default.nix
index b1d022330462..2e388f2186f6 100644
--- a/pkgs/tools/misc/opentsdb/default.nix
+++ b/pkgs/tools/misc/opentsdb/default.nix
@@ -1,16 +1,21 @@
-{ stdenv, fetchurl, curl, jdk, jre, makeWrapper, nettools, python }:
+{ stdenv, autoconf, automake, fetchurl, curl, jdk, jre, makeWrapper, nettools, python }:
 with stdenv.lib;
 stdenv.mkDerivation rec {
-  name = "opentsdb-2.0.1";
+  name = "opentsdb-2.1.0-rc1";
 
   src = fetchurl {
-    url = https://github.com/OpenTSDB/opentsdb/releases/download/v2.0.1/opentsdb-2.0.1.tar.gz;
-    sha256 = "1q2gkl72yjzd8yrggl0018m9s8mc9zwnz3d8ias54vqh3irypc2c";
+    url = https://github.com/OpenTSDB/opentsdb/archive/v2.1.0RC1.tar.gz;
+    sha256 = "01li02j8kjanmas2gxkcz3gsn54nyfyvqdylxz3fqqjgg6y7hrm7";
   };
 
-  buildPhase = "find .";
+  buildInputs = [ autoconf automake curl jdk makeWrapper nettools python ];
 
-  buildInputs = [ curl jdk makeWrapper nettools python ];
+  configurePhase = ''
+    ./bootstrap
+    mkdir build
+    cd build
+    ../configure --prefix=$out
+  '';
 
   installPhase = ''
     make install
