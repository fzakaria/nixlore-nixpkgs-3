From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] Surefire plugin
Date: Tue, 02 Feb 2016 15:16:08 +0000
Message-ID: <12770.patch.de982fb93e8a@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/de982fb93e8af62d52cb5825f06a7e8cc6b82fb8
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-plugin-plugin/bootstrap.nix         | 11 ++++++++
 .../maven-surefire-plugin/default.nix         | 24 ++++++++++++++++-
 pkgs/development/java-modules/poms.nix        | 26 +++++++++++++++++--
 pkgs/top-level/all-packages.nix               |  3 +++
 4 files changed, 61 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
index fff3d71e5196..6348f7ae19a1 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
@@ -66,4 +66,15 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.1";
     m2File = "maven-plugin-plugin-3.1.jar";
   };
+
+  mavenPlugin32Jar = fetchmaven {
+    version = "3.2";
+    name = "bootstrap-maven-plugin-plugin-jar-3.2";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-plugin-plugin/3.2/maven-plugin-plugin-3.2.jar";
+      sha256 = "1jy9ghdk36qqnz413jc7glyp8kps4f7h69mpr2h073zb2qcpayl8";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.2";
+    m2File = "maven-plugin-plugin-3.2.jar";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
index 16f0f471bb8d..31f8d08f7154 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
@@ -17,6 +17,28 @@ rec {
     };
   };
 
+  mavenSurefire23 = mavenSurefireGen {
+    name = "maven-surefire-plugin-2.3";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.3/maven-surefire-plugin/";
+      rev = 1724719;
+      sha256 = "0ivnnv9w58fgcxngbwd3npsakc9cn8qlzcd13lyhzyc6nkdw9f3b";
+    };
+    mavenDeps = [ surefireParent23 ];
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.3";
+  };
+
+  mavenSurefire231 = mavenSurefireGen {
+    name = "maven-surefire-plugin-2.3.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.3.1/maven-surefire-plugin/";
+      rev = 1724719;
+      sha256 = "1h21n515abqhznn91ngfx3ygpglvqmx1ysjkw00drxy2ls1mln10";
+    };
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenCompiler31Jar bootstrapMavenPlugin32Jar bootstrapMavenResources26Jar apacheParent3 mavenParent5 mavenSurefire23 surefireParent231 ];
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.3.1";
+  };
+
   mavenSurefire243 = mavenSurefireGen {
     name = "maven-surefire-plugin-2.4.3";
     src = fetchsvn {
@@ -24,7 +46,7 @@ rec {
       rev = 1724719;
       sha256 = "0f07rwfwb67dwywvfsd77qgyn3pafl1hm010j9wp3sy0ckyl13pm";
     };
-    mavenDeps = [ surefireParent243 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenCompiler31Jar bootstrapMavenPlugin32Jar bootstrapMavenRemoteResources10alpha6Jar bootstrapMavenResources26Jar apacheParent4 mavenParent7 mavenSurefire231 surefireParent243 ];
     m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.4.3";
   };
 }
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index b850321e8ae0..4d1d3dc01af7 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -464,12 +464,34 @@ rec {
     m2File = "plexus-2.0.5.pom";
   };
 
+  surefireParent23 = fetchmaven {
+    version = "2.3";
+    name = "surefire-pom-2.3";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.3/pom.xml";
+      sha256 = "1v9l261fa6bvwippnh4v3780zjiy254hj56j7za1hcsl4cf53pfb";
+    };
+    m2Path = "org/apache/maven/surefire/surefire/2.3";
+    m2File = "surefire-2.3.pom";
+  };
+
+  surefireParent231 = fetchmaven {
+    version = "2.3.1";
+    name = "surefire-pom-2.3.1";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.3.1/pom.xml";
+      sha256 = "1bkm8j884gng2n8f61xj2yhqgj2m7pxxdd3aw96v2j4iyqh6i0n8";
+    };
+    m2Path = "org/apache/maven/surefire/surefire/2.3.1";
+    m2File = "surefire-2.3.1.pom";
+  };
+
   surefireParent243 = fetchmaven {
     version = "2.4.3";
     name = "surefire-pom-2.4.3";
     src = fetchurl rec {
-      url = "https://raw.githubusercontent.com/sonatype/plexus-pom/plexus-2.0.5/pom.xml";
-      sha256 = "4882f9y732q5nb7c39ysv6rs744hcmqz2s66nqcyn3ckxdn8y655";
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.4.3/pom.xml";
+      sha256 = "1app47rsdqa44q6c7c20ddmjzirg76i4phz21d6d1cj0xfqlar76";
     };
     m2Path = "org/apache/maven/surefire/surefire/2.4.3";
     m2File = "surefire-2.4.3.pom";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d51d7510c0b6..7334da9c3392 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4340,6 +4340,7 @@ let
     bootstrapMavenPlugin27Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin27Jar;
     bootstrapMavenPlugin28Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin28Jar;
     bootstrapMavenPlugin31Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin31Jar;
+    bootstrapMavenPlugin32Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin32Jar;
 
     bootstrapMavenRemoteResources = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
     bootstrapMavenRemoteResources10alpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
@@ -4414,6 +4415,8 @@ let
     mavenSite31 = self.mavenPlugins.mavenSiteGen.mavenSite31;
 
     mavenSurefireGen = callPackage ../development/java-modules/maven-plugins/maven-surefire-plugin { };
+    mavenSurefire23 = self.mavenPlugins.mavenSurefireGen.mavenSurefire23;
+    mavenSurefire231 = self.mavenPlugins.mavenSurefireGen.mavenSurefire231;
     mavenSurefire243 = self.mavenPlugins.mavenSurefireGen.mavenSurefire243;
 
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
