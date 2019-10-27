From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] treewide: fix structured-attrs build errors
Date: Sun, 27 Oct 2019 10:48:56 +0000
Message-ID: <72074.patch.7bac61638fc4@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/7bac61638fc47cb1bbd0b7b946e2d49cccd15bd5
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix         | 11 ++++++-----
 .../build-support/fetchurl/write-mirror-list.sh |  4 ----
 .../libraries/java/dbus-java/default.nix        | 15 ++++++++++-----
 .../libraries/java/libmatthew-java/default.nix  |  8 ++++++--
 pkgs/servers/http/tomcat/axis2/builder.sh       | 15 ---------------
 pkgs/servers/http/tomcat/axis2/default.nix      | 15 ++++++++++++++-
 .../disnix/DisnixWebService/default.nix         | 17 ++++++++++++-----
 7 files changed, 48 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/build-support/fetchurl/write-mirror-list.sh
 delete mode 100644 pkgs/servers/http/tomcat/axis2/builder.sh

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 7d23a3a7f8f1..00215efd7527 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -10,11 +10,12 @@ let
   # resulting store derivations (.drv files) much smaller, which in
   # turn makes nix-env/nix-instantiate faster.
   mirrorsFile =
-    buildPackages.stdenvNoCC.mkDerivation ({
-      name = "mirrors-list";
-      builder = ./write-mirror-list.sh;
-      preferLocalBuild = true;
-    } // mirrors);
+    buildPackages.runCommandNoCCLocal "mirrors-list" {
+      env = stdenvNoCC.lib.mapAttrs (k: m: toString m) mirrors;
+    } ''
+      # !!! this is kinda hacky.
+      set | grep -E '^[a-zA-Z]+=.*://' > $out
+    '';
 
   # Names of the master sites that are mirrored (i.e., "sourceforge",
   # "gnu", etc.).
diff --git a/pkgs/build-support/fetchurl/write-mirror-list.sh b/pkgs/build-support/fetchurl/write-mirror-list.sh
deleted file mode 100644
index 2dabd2e722be..000000000000
--- a/pkgs/build-support/fetchurl/write-mirror-list.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-source $stdenv/setup
-
-# !!! this is kinda hacky.
-set | grep -E '^[a-zA-Z]+=.*://' > $out
diff --git a/pkgs/development/libraries/java/dbus-java/default.nix b/pkgs/development/libraries/java/dbus-java/default.nix
index 5ec10cc7e0df..ba427b4f6da1 100644
--- a/pkgs/development/libraries/java/dbus-java/default.nix
+++ b/pkgs/development/libraries/java/dbus-java/default.nix
@@ -6,12 +6,17 @@ stdenv.mkDerivation {
     url = https://dbus.freedesktop.org/releases/dbus-java/dbus-java-2.7.tar.gz;
     sha256 = "0cyaxd8x6sxmi6pklkkx45j311a6w51fxl4jc5j3inc4cailwh5y";
   };
-  JAVA_HOME=jdk;
-  JAVA="${jdk}/bin/java";
-  PREFIX=''''${out}'';
-  JAVAUNIXLIBDIR="${libmatthew_java}/lib/jni";
-  JAVAUNIXJARDIR="${libmatthew_java}/share/java";
+
+  env = {
+    JAVA_HOME = toString jdk;
+    JAVA = "${jdk}/bin/java";
+    PREFIX = placeholder "out";
+    JAVAUNIXLIBDIR = "${libmatthew_java}/lib/jni";
+    JAVAUNIXJARDIR = "${libmatthew_java}/share/java";
+  };
+
   buildInputs = [ gettext jdk ];
+
   # I'm too lazy to build the documentation
   preBuild = ''
     sed -i -e "s|all: bin doc man|all: bin|" \
diff --git a/pkgs/development/libraries/java/libmatthew-java/default.nix b/pkgs/development/libraries/java/libmatthew-java/default.nix
index 98291a7763ca..bbd3f873d66b 100644
--- a/pkgs/development/libraries/java/libmatthew-java/default.nix
+++ b/pkgs/development/libraries/java/libmatthew-java/default.nix
@@ -6,8 +6,12 @@ stdenv.mkDerivation {
     url = https://src.fedoraproject.org/repo/pkgs/libmatthew-java/libmatthew-java-0.8.tar.gz/8455b8751083ce25c99c2840609271f5/libmatthew-java-0.8.tar.gz;
     sha256 = "1yldkhsdzm0a41a0i881bin2jklhp85y3ah245jd6fz3npcx7l85";
   };
-  JAVA_HOME=jdk;
-  PREFIX=''''${out}'';
+
+  env = {
+    JAVA_HOME = toString jdk;
+    PREFIX = placeholder "out";
+  };
+
   buildInputs = [ jdk ];
 
   meta = with stdenv.lib; {
diff --git a/pkgs/servers/http/tomcat/axis2/builder.sh b/pkgs/servers/http/tomcat/axis2/builder.sh
deleted file mode 100644
index 2e36367e9dcf..000000000000
--- a/pkgs/servers/http/tomcat/axis2/builder.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-source $stdenv/setup
-
-unzip $src
-cd axis2-*
-mkdir -p $out
-cp -av * $out
-cd webapp
-ant
-cd ..
-mkdir -p $out/webapps
-cp dist/axis2.war $out/webapps
-cd $out/webapps
-mkdir axis2
-cd axis2
-unzip ../axis2.war
diff --git a/pkgs/servers/http/tomcat/axis2/default.nix b/pkgs/servers/http/tomcat/axis2/default.nix
index 59a4ab6e5b49..9247915136d8 100644
--- a/pkgs/servers/http/tomcat/axis2/default.nix
+++ b/pkgs/servers/http/tomcat/axis2/default.nix
@@ -10,7 +10,20 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ unzip apacheAnt jdk ];
-  builder = ./builder.sh;
+
+  installPhase = ''
+    mkdir -p $out
+    cp -av * $out
+    cd webapp
+    ant
+    cd ..
+    mkdir -p $out/webapps
+    cp dist/axis2.war $out/webapps
+    cd $out/webapps
+    mkdir axis2
+    cd axis2
+    unzip ../axis2.war
+  '';
 
   meta = {
     description = "Web Services / SOAP / WSDL engine, the successor to the widely used Apache Axis SOAP stack";
diff --git a/pkgs/tools/package-management/disnix/DisnixWebService/default.nix b/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
index dd64241fd372..20f485b8fb19 100644
--- a/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
+++ b/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
@@ -6,19 +6,26 @@ stdenv.mkDerivation {
     url = https://github.com/svanderburg/DisnixWebService/releases/download/DisnixWebService-0.9/DisnixWebService-0.9.tar.gz;
     sha256 = "1z7w44bf023c0aqchjfi4mla3qbhsh87mdzx7pqn0sy74cjfgqvl";
   };
+
   buildInputs = [ apacheAnt jdk ];
-  PREFIX = ''''${env.out}'';
-  AXIS2_LIB = "${axis2}/lib";
-  AXIS2_WEBAPP = "${axis2}/webapps/axis2";
-  DBUS_JAVA_LIB = "${dbus_java}/share/java";
+
+  env = {
+    PREFIX = placeholder "out";
+    AXIS2_LIB = "${axis2}/lib";
+    AXIS2_WEBAPP = "${axis2}/webapps/axis2";
+    DBUS_JAVA_LIB = "${dbus_java}/share/java";
+  };
+
   prePatch = ''
     sed -i -e "s|#JAVA_HOME=|JAVA_HOME=${jdk}|" \
        -e "s|#AXIS2_LIB=|AXIS2_LIB=${axis2}/lib|" \
         scripts/disnix-soap-client
   '';
+
   buildPhase = "ant";
+
   installPhase = "ant install";
-  
+
   meta = {
     description = "A SOAP interface and client for Disnix";
     license = stdenv.lib.licenses.mit;
