From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] activemq: 5.8.0 -> 5.13.2
Date: Tue, 15 Mar 2016 02:10:07 +0000
Message-ID: <13930.patch.2be76d8b4895@nixpkgs.nixlore.dev>
In-Reply-To: <13930@nixpkgs.nixlore.dev>
References: <13930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13930/commits/2be76d8b48956e8e6d848e705c55db7243f56a96
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems Activemq was "split" in to 5.8.0 and 5.12.1 only to keep from
trampling someone on 5.8.0. This is to the point of not upgrading the
default, but making a new activemq attribute specific for 512.

As far as I can tell, there is no good reason to stay providing 5.8.0,
so this is the proposal to delete it.

Note: There are over 1,000 fixes between 5.9.0 to 5.13.2.
---
 .../libraries/apache-activemq/5.12.nix        |  6 ----
 .../libraries/apache-activemq/5.8.nix         |  6 ----
 .../libraries/apache-activemq/default.nix     | 29 ++++++++++++++++++
 .../libraries/apache-activemq/recent.nix      | 30 -------------------
 pkgs/top-level/all-packages.nix               |  4 +--
 5 files changed, 30 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/libraries/apache-activemq/5.12.nix
 delete mode 100644 pkgs/development/libraries/apache-activemq/5.8.nix
 create mode 100644 pkgs/development/libraries/apache-activemq/default.nix
 delete mode 100644 pkgs/development/libraries/apache-activemq/recent.nix

diff --git a/pkgs/development/libraries/apache-activemq/5.12.nix b/pkgs/development/libraries/apache-activemq/5.12.nix
deleted file mode 100644
index e2e3af96532a..000000000000
--- a/pkgs/development/libraries/apache-activemq/5.12.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./recent.nix
-  rec {
-    version = "5.12.1";
-    sha256 = "1hn6pls12dzc2fngz6lji7kmz7blvd3z1dq4via8gd4fjflmw5c9";
-    mkUrl = name: "mirror://apache/activemq/${version}/${name}-bin.tar.gz";
-  }
diff --git a/pkgs/development/libraries/apache-activemq/5.8.nix b/pkgs/development/libraries/apache-activemq/5.8.nix
deleted file mode 100644
index 7e4644895e96..000000000000
--- a/pkgs/development/libraries/apache-activemq/5.8.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-import ./recent.nix
-  rec {
-    version = "5.8.0";
-    sha256 = "12a1lmmqapviqdgw307jm07vw1z5q53r56pkbp85w9wnqwspjrbk";
-    mkUrl = name: "mirror://apache/activemq/apache-activemq/${version}/${name}-bin.tar.gz";
-  }
diff --git a/pkgs/development/libraries/apache-activemq/default.nix b/pkgs/development/libraries/apache-activemq/default.nix
new file mode 100644
index 000000000000..0e3a1ccd3c48
--- /dev/null
+++ b/pkgs/development/libraries/apache-activemq/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "apache-activemq-${version}";
+  version = "5.13.2";
+
+  src = fetchurl {
+    sha256 = "0vrgny8fw973xvr3w4wc1s44z50b0c2hgcqa91s8fbx2yjmqn5xy";
+    url = "mirror://apache/activemq/${version}/${name}-bin.tar.gz";
+  };
+
+  phases = [ "unpackPhase" "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out
+    mv * $out/
+    for j in `find $out/lib -name "*.jar"`; do
+      cp="''${cp:+"$cp:"}$j";
+    done
+    echo "CLASSPATH=$cp" > $out/lib/classpath.env
+  '';
+
+  meta = {
+    homepage = http://activemq.apache.org/;
+    description = "Messaging and Integration Patterns server written in Java";
+    license = stdenv.lib.licenses.asl20;
+  };
+
+}
diff --git a/pkgs/development/libraries/apache-activemq/recent.nix b/pkgs/development/libraries/apache-activemq/recent.nix
deleted file mode 100644
index a69880233433..000000000000
--- a/pkgs/development/libraries/apache-activemq/recent.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ version, sha256, mkUrl }:
-# use a function to make the source url, because the url schemes differ between 5.8.0 and greater
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  name = "apache-activemq-${version}";
-
-  src = fetchurl {
-    url = mkUrl name;
-    inherit sha256;
-  };
-
-  phases = [ "unpackPhase" "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out
-    mv * $out/
-    for j in `find $out/lib -name "*.jar"`; do
-      cp="''${cp:+"$cp:"}$j";
-    done
-    echo "CLASSPATH=$cp" > $out/lib/classpath.env
-  '';
-
-  meta = {
-    homepage = http://activemq.apache.org/;
-    description = "Messaging and Integration Patterns server written in Java";
-    license = stdenv.lib.licenses.asl20;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9de7c9defaf7..fd443f56843b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6406,9 +6406,7 @@ let
 
   acl = callPackage ../development/libraries/acl { };
 
-  activemq = callPackage ../development/libraries/apache-activemq/5.8.nix { };
-
-  activemq512 = callPackage ../development/libraries/apache-activemq/5.12.nix { };
+  activemq = callPackage ../development/libraries/apache-activemq { };
 
   adns = callPackage ../development/libraries/adns { };
 
