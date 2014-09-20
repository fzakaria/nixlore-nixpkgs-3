From: "Daniel Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update maven to 3.2.3 and put it in a more sensible location
Date: Sat, 20 Sep 2014 15:32:04 +0000
Message-ID: <4187.patch.92d47349724d@nixpkgs.nixlore.dev>
In-Reply-To: <4187@nixpkgs.nixlore.dev>
References: <4187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4187/commits/92d47349724dee6fdb0e1b8e697e1193e5e6a0db
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/apache-maven/builder.sh    | 17 +++++++++++++
 .../build-managers/apache-maven/default.nix   | 24 +++++++++++++++++++
 pkgs/misc/maven/builder.sh                    | 17 -------------
 pkgs/misc/maven/default.nix                   | 24 -------------------
 pkgs/top-level/all-packages.nix               |  6 ++---
 5 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/apache-maven/builder.sh
 create mode 100644 pkgs/development/tools/build-managers/apache-maven/default.nix
 delete mode 100644 pkgs/misc/maven/builder.sh
 delete mode 100644 pkgs/misc/maven/default.nix

diff --git a/pkgs/development/tools/build-managers/apache-maven/builder.sh b/pkgs/development/tools/build-managers/apache-maven/builder.sh
new file mode 100644
index 000000000000..03e4a0414026
--- /dev/null
+++ b/pkgs/development/tools/build-managers/apache-maven/builder.sh
@@ -0,0 +1,17 @@
+source $stdenv/setup
+
+unpackPhase
+
+mkdir -p $out
+cp -r $name/* $out
+
+wrapProgram $out/bin/mvn --set JAVA_HOME "$jdk"
+
+# Add the maven-axis and JIRA plugin by default when using maven 1.x
+if [ -e $out/bin/maven ]
+then
+  export OLD_HOME=$HOME
+  export HOME=.
+  $out/bin/maven plugin:download -DgroupId=maven-plugins -DartifactId=maven-axis-plugin -Dversion=0.7
+  export HOME=OLD_HOME
+fi
diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
new file mode 100644
index 000000000000..69dbf46bcddc
--- /dev/null
+++ b/pkgs/development/tools/build-managers/apache-maven/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, jdk, makeWrapper }:
+
+assert jdk != null;
+
+stdenv.mkDerivation {
+  name = "apache-maven-3.2.3";
+
+  builder = ./builder.sh;
+
+  src = fetchurl {
+    url = mirror://apache/maven/maven-3/3.2.3/binaries/apache-maven-3.2.3-bin.tar.gz;
+    sha256 = "1vd81bhj68mhnkb0zlarshlk61i2n160pyxxmrc739p3vsm08gxz";
+  };
+
+  buildInputs = [ makeWrapper ];
+
+  inherit jdk;
+
+  meta = with stdenv.lib; {
+    description = "Build automation tool (used primarily for Java projects)";
+    homepage = http://maven.apache.org/;
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/misc/maven/builder.sh b/pkgs/misc/maven/builder.sh
deleted file mode 100644
index 03e4a0414026..000000000000
--- a/pkgs/misc/maven/builder.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-source $stdenv/setup
-
-unpackPhase
-
-mkdir -p $out
-cp -r $name/* $out
-
-wrapProgram $out/bin/mvn --set JAVA_HOME "$jdk"
-
-# Add the maven-axis and JIRA plugin by default when using maven 1.x
-if [ -e $out/bin/maven ]
-then
-  export OLD_HOME=$HOME
-  export HOME=.
-  $out/bin/maven plugin:download -DgroupId=maven-plugins -DartifactId=maven-axis-plugin -Dversion=0.7
-  export HOME=OLD_HOME
-fi
diff --git a/pkgs/misc/maven/default.nix b/pkgs/misc/maven/default.nix
deleted file mode 100644
index b7cb84fbb3c4..000000000000
--- a/pkgs/misc/maven/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, jdk, makeWrapper }:
-
-assert jdk != null;
-
-stdenv.mkDerivation {
-  name = "apache-maven-3.1.1";
-
-  builder = ./builder.sh;
-
-  src = fetchurl {
-    url = mirror://apache/maven/binaries/apache-maven-3.1.1-bin.tar.gz;
-    sha256 = "06ymc5y8bp5crcz74z2m9pf58aid5q11v2klnjmxb4ar8mkd8zh7";
-  };
-
-  buildInputs = [ makeWrapper ];
-
-  inherit jdk;
-
-  meta = with stdenv.lib; {
-    description = "Build automation tool (used primarily for Java projects)";
-    homepage = http://maven.apache.org/;
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef3cd3d91f50..85fc58d7b7f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4283,6 +4283,9 @@ let
 
   lttv = callPackage ../development/tools/misc/lttv { };
 
+  maven = maven3;
+  maven3 = callPackage ../development/tools/build-managers/apache-maven { jdk = openjdk; };
+
   mk = callPackage ../development/tools/build-managers/mk { };
 
   neoload = callPackage ../development/tools/neoload {
@@ -11594,9 +11597,6 @@ let
 
   martyr = callPackage ../development/libraries/martyr { };
 
-  maven = maven3;
-  maven3 = callPackage ../misc/maven { jdk = openjdk; };
-
   mess = callPackage ../misc/emulators/mess {
     inherit (pkgs.gnome) GConf;
   };
