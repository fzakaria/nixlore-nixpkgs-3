From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] Cleanup
Date: Tue, 02 Feb 2016 15:15:48 +0000
Message-ID: <12770.patch.18d99a370b40@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/18d99a370b40055c6492ec69e69f2f6d189f68b5
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/commons-io.nix                | 4 ++--
 .../java-modules/maven-plugins/wagon-webdav/default.nix     | 6 +++---
 pkgs/development/java-modules/poms.nix                      | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/java-modules/commons-io.nix b/pkgs/development/java-modules/commons-io.nix
index bc14dc6c4f1f..92c6c9da1551 100644
--- a/pkgs/development/java-modules/commons-io.nix
+++ b/pkgs/development/java-modules/commons-io.nix
@@ -1,8 +1,8 @@
-{ stdenv, fetchsvn, fetchurl, maven, fetchmaven, rsync, mavenbuild, pkgs }:
+{ stdenv, fetchsvn, fetchurl, fetchmaven, mavenbuild, pkgs }:
 
 with pkgs.mavenPlugins;
 with import ./poms.nix { inherit fetchurl; inherit fetchmaven; };
-  
+
 let
   version = "2.2";
 in mavenbuild rec {
diff --git a/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix b/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
index 1ec833c6feb2..340e45802339 100644
--- a/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/wagon-webdav/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchsvn, mavenbuild, fetchmaven, fetchurl, pkgs }:
+{ stdenv, fetchsvn, mavenbuild, fetchmaven, fetchurl }:
 
 with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
 
@@ -8,7 +8,7 @@ rec {
 
     meta = {
       homepage = http://maven.apache.org/wagon/wagon-providers/wagon-webdav-jackrabbit/;
-      description = "";
+      description = "This component is an implementation of Wagon provider for WebDAV server access";
       license = stdenv.lib.licenses.asl20;
       platforms = stdenv.lib.platforms.all;
       maintainers = with stdenv.lib.maintainers;
@@ -26,4 +26,4 @@ rec {
     mavenDeps = [ apacheParent4 ];
     m2Path = "/org/apache/maven/wagon/wagon-webdav/1.0-beta-2";
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 7032f13fd987..b95f732a047b 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -3,7 +3,7 @@
 
 rec {
   apacheCommonsParent24 = fetchmaven {
-    version = "24";
+    version = 24;
     name = "commons-parent";
     src = fetchurl rec {
       url = "http://svn.apache.org/repos/asf/commons/proper/commons-parent/tags/commons-parent-24/pom.xml";
