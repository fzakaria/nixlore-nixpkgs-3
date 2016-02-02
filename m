From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] maven-site-plugin
Date: Tue, 02 Feb 2016 15:15:52 +0000
Message-ID: <12770.patch.b13f76f9b5c5@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/b13f76f9b5c5835a9d7c1f3d10d351ccad47e828
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-enforcer-plugin/default.nix         |  2 +-
 .../maven-site-plugin/default.nix             | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 3 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
index e8e30fd70b92..b7f4df64c628 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "1ph1qlcxpbrc00cmfc0aqdjv9n4v5qmlswgvk9c4l6fhd7jv8i3d";
     };
-    mavenDeps = [ apacheParent6 apacheParent7 mavenParent13 mavenParent17 mavenPlugins14 mavenRemoteResources11Jar mavenRemoteResources11Pom ];
+    mavenDeps = [ apacheParent6 apacheParent7 mavenParent13 mavenParent17 mavenPlugins14 mavenRemoteResources11Jar mavenRemoteResources11Pom mavenSite30beta3 ];
     m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0";
   };
 
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
new file mode 100644
index 000000000000..1cf0277f1393
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenSiteGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-site-plugin/;
+      description = "The Site Plugin is used to generate a site for the project. The generated site also includes the project's reports that were configured in the POM.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenSite30beta3 = mavenSiteGen {
+    name = "maven-site-plugin-3.0-beta-3";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-site-plugin-3.0-beta-3/";
+      rev = 1724719;
+      sha256 = "0q4sm09vgvavf2ylhdsw9bn9ihmi5l1wv0hz9n8riiar5g0w960a";
+    };
+    mavenDeps = [ apacheParent6 apacheParent9 mavenParent13 mavenParent16 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
+    m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.0-beta-3";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98e529dd9f0f..1bc198102e4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4321,6 +4321,9 @@ let
     mavenRemoteResources121Jar = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources121Jar;
     mavenRemoteResources121Pom = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources121Pom;
 
+    mavenSiteGen = callPackage ../development/java-modules/maven-plugins/maven-site-plugin { };
+    mavenSite30beta3 = self.mavenPlugins.mavenSiteGen.mavenSite30beta3;
+
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
 
