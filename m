From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] Remove jdt-sdk
Date: Fri, 04 Nov 2016 02:11:33 +0000
Message-ID: <20142.patch.d8fc6c75fee1@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/d8fc6c75fee1f19e08ddb637ed382d0d95420bf9
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is dead, the links no longer available.
---
 pkgs/development/eclipse/jdt-sdk/builder.sh  |  7 -------
 pkgs/development/eclipse/jdt-sdk/default.nix | 15 ---------------
 pkgs/top-level/all-packages.nix              | 18 ++++++++----------
 3 files changed, 8 insertions(+), 32 deletions(-)
 delete mode 100755 pkgs/development/eclipse/jdt-sdk/builder.sh
 delete mode 100644 pkgs/development/eclipse/jdt-sdk/default.nix

diff --git a/pkgs/development/eclipse/jdt-sdk/builder.sh b/pkgs/development/eclipse/jdt-sdk/builder.sh
deleted file mode 100755
index 40de662b775f..000000000000
--- a/pkgs/development/eclipse/jdt-sdk/builder.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-set -e
-
-source $stdenv/setup
-
-unzip $src 
-mkdir $out
-mv eclipse $out/
diff --git a/pkgs/development/eclipse/jdt-sdk/default.nix b/pkgs/development/eclipse/jdt-sdk/default.nix
deleted file mode 100644
index 40d1589f770d..000000000000
--- a/pkgs/development/eclipse/jdt-sdk/default.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{stdenv, fetchurl, unzip}:
-
-stdenv.mkDerivation ( rec {
-  pname = "eclipse-JDT-SDK";
-  version = "3.3.2";
-  name = "${pname}-${version}";
-
-  builder = ./builder.sh;
-  src = fetchurl {
-    url = http://sunsite.informatik.rwth-aachen.de/eclipse/downloads/drops/R-3.3.2-200802211800/eclipse-JDT-SDK-3.3.2.zip;
-    md5 = "f9e513b7e3b609feef28651c07807b17";
-  };
-
-  buildInputs = [unzip];
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31d0cd2c1507..fa49a691215e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2450,13 +2450,13 @@ in
     enableNpm = false;
   };
 
-  nodejs-7_x = callPackage ../development/web/nodejs/v7.nix {                                                                                                 
-    libtool = darwin.cctools;                                                                                                                                 
-  };                                                                                                                                                          
-                                                                                                                                                              
-  nodejs-slim-7_x = callPackage ../development/web/nodejs/v7.nix {                                                                                            
-    libtool = darwin.cctools;                                                                                                                                 
-    enableNpm = false;                                                                                                                                        
+  nodejs-7_x = callPackage ../development/web/nodejs/v7.nix {
+    libtool = darwin.cctools;
+  };
+
+  nodejs-slim-7_x = callPackage ../development/web/nodejs/v7.nix {
+    libtool = darwin.cctools;
+    enableNpm = false;
   };
 
   nodePackages_6_x = callPackage ../development/node-packages/default-v6.nix {
@@ -3420,7 +3420,7 @@ in
   rtmpdump_gnutls = rtmpdump.override { gnutlsSupport = true; opensslSupport = false; };
 
   reaverwps = callPackage ../tools/networking/reaver-wps {};
-  
+
   reaverwps-t6x = callPackage ../tools/networking/reaver-wps-t6x {};
 
   recordmydesktop = callPackage ../applications/video/recordmydesktop { };
@@ -5694,8 +5694,6 @@ in
 
   ecj = callPackage ../development/eclipse/ecj { };
 
-  jdtsdk = callPackage ../development/eclipse/jdt-sdk { };
-
   jruby = callPackage ../development/interpreters/jruby { };
 
   jython = callPackage ../development/interpreters/jython {};
