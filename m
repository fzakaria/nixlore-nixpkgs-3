From: "Tim Steinbach" <tim.steinbach@exinda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] Little bit more progress
Date: Tue, 02 Feb 2016 15:16:12 +0000
Message-ID: <12770.patch.4fea5f972988@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/4fea5f97298833906425a867870598ad2fa47f8b
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/maven-archiver.nix |  5 +++--
 pkgs/development/java-modules/poms.nix           | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                  |  2 +-
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/java-modules/maven-archiver.nix b/pkgs/development/java-modules/maven-archiver.nix
index 350c02a54467..f8f8a7e658cf 100644
--- a/pkgs/development/java-modules/maven-archiver.nix
+++ b/pkgs/development/java-modules/maven-archiver.nix
@@ -1,7 +1,8 @@
 { stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
 
 with pkgs.mavenPlugins;
-with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+with pkgs.javaPackages;
+with import ./poms.nix { inherit fetchurl; inherit fetchmaven; };
 
 rec {
   mavenArchiverGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
@@ -24,7 +25,7 @@ rec {
       rev = 1724719;
       sha256 = "1irxgz6amxq1f5q6w7lq77ay6yc0g1lr9ys8vy7xhaaxrj3c7875";
     };
-    mavenDeps = [  ];
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenInstall231Jar bootstrapMavenJar231Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar bootstrapMavenSurefire272Jar apacheParent9 mavenArtifact206 mavenModel206 mavenParent16 mavenProject206 mavenShared15 ];
     m2Path = "/org/apache/maven/maven-archiver/2.4.1";
   };
 }
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 4d1b23e61bc4..c21cecf24580 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -474,6 +474,18 @@ rec {
     m2File = "maven-plugin-tools-3.2.pom";
   };
 
+  mavenShared15 = fetchmaven {
+    version = "15";
+    name = "maven-shared-components";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/shared/tags/maven-shared-components-15/pom.xml";
+      sha256 = "1n2lfks6h5iaqyhf2av5mfdq7sylbwg87a12ivlnlql8icg5b0ar";
+    };
+    m2Path = "org/apache/maven/shared/maven-shared-components/15";
+    m2File = "maven-shared-components-15.pom";
+  };
+
+
   plexusParent205 = fetchmaven {
     version = "2.0.5";
     name = "plexus-pom-2.0.5";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05e9e2ffa89e..f1ea4ac5e733 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4311,7 +4311,7 @@ let
       (callPackage ../development/compilers/oraclejdk/jdk8psu-linux.nix { inherit installjdk; });
 
   javaPackages = {
-    commonsIo = callPackage ../development/java-modules/commons-io.nix {};
+    commonsIo =  callPackage ../development/java-modules/commons-io.nix {};
 
     mavenArchiver = callPackage ../development/java-modules/maven-archiver.nix {};
     mavenArchiver241 = self.javaPackages.mavenArchiver.mavenArchiver241;
