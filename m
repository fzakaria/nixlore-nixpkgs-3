From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] net_snmp: fix darwin build
Date: Sun, 28 Aug 2016 19:42:42 +0000
Message-ID: <18063.patch.1127414b5d5d@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063/commits/1127414b5d5d6787962de0b92a2f00d87af51eeb
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/net-snmp/default.nix | 9 +++++++--
 pkgs/top-level/all-packages.nix              | 4 +++-
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/net-snmp/default.nix b/pkgs/servers/monitoring/net-snmp/default.nix
index c7eec4b91b32..62a4c36fe6f4 100644
--- a/pkgs/servers/monitoring/net-snmp/default.nix
+++ b/pkgs/servers/monitoring/net-snmp/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, autoreconfHook, file, openssl, perl, unzip }:
+{ stdenv, fetchurl, autoreconfHook, file, openssl, perl, unzip
+, IOKit ? null, DiskArbitration ? null, ApplicationServices ? null }:
 
 stdenv.mkDerivation rec {
   name = "net-snmp-5.7.3";
@@ -16,6 +17,9 @@ stdenv.mkDerivation rec {
 
       # http://comments.gmane.org/gmane.network.net-snmp.user/32434
       substituteInPlace "man/Makefile.in" --replace 'grep -vE' '@EGREP@ -v'
+
+      ln -s "darwin13.h" "include/net-snmp/system/darwin14.h"
+      ln -s "darwin13.h" "include/net-snmp/system/darwin15.h"
     '';
 
   configureFlags =
@@ -27,7 +31,8 @@ stdenv.mkDerivation rec {
       "--with-openssl=${openssl.dev}"
     ] ++ stdenv.lib.optional stdenv.isLinux "--with-mnttab=/proc/mounts";
 
-  buildInputs = [ autoreconfHook file perl unzip openssl ];
+  buildInputs = [ autoreconfHook file perl unzip openssl ]
+    ++ stdenv.lib.optionals stdenv.isDarwin [ IOKit DiskArbitration ApplicationServices ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30ec3b57e37f..72c2b3638771 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10520,7 +10520,9 @@ in
 
   neo4j = callPackage ../servers/nosql/neo4j { };
 
-  net_snmp = callPackage ../servers/monitoring/net-snmp { };
+  net_snmp = callPackage ../servers/monitoring/net-snmp {
+    inherit (darwin.apple_sdk.frameworks) IOKit DiskArbitration ApplicationServices;
+  };
 
   newrelic-sysmond = callPackage ../servers/monitoring/newrelic-sysmond { };
 
