From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] Add plexus-component-metadata
Date: Tue, 02 Feb 2016 15:16:01 +0000
Message-ID: <12770.patch.fe4dba8ce115@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/fe4dba8ce115b40027b4ee867f955234e200d40b
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-clean-plugin/bootstrap.nix          | 11 +++++++
 .../maven-install-plugin/default.nix          | 11 +++++++
 .../maven-plugin-plugin/bootstrap.nix         | 11 +++++++
 .../maven-resources-plugin/bootstrap.nix      | 11 +++++++
 .../maven-site-plugin/default.nix             |  2 +-
 .../plexus-component-metadata/default.nix     | 30 +++++++++++++++++++
 pkgs/development/java-modules/poms.nix        | 22 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 +++++
 8 files changed, 104 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/plexus-component-metadata/default.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
index 22888312db51..f78e8b6f79ce 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
@@ -12,6 +12,17 @@ rec {
     m2File = "maven-clean-plugin-2.3.jar";
   };
 
+  mavenClean24Jar = fetchmaven {
+    version = "2.4";
+    name = "bootstrap-maven-clean-plugin-jar-2.4";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-clean-plugin/2.4/maven-clean-plugin-2.4.jar";
+      sha256 = "1d7dr9prckn0df3pckpra227ygbnq76qfrf64zbq8s2haj8dywfr";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.4";
+    m2File = "maven-clean-plugin-2.4.jar";
+  };
+
   mavenClean241Jar = fetchmaven {
     version = "2.4.1";
     name = "bootstrap-maven-clean-plugin-jar-2.4.1";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
index 6c3875630a35..afa1cd2d214c 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
@@ -17,6 +17,17 @@ rec {
     };
   };
 
+  mavenInstall23 = mavenInstallGen {
+    name = "maven-install-plugin-2.3";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-install-plugin-2.3/";
+      rev = 1724719;
+      sha256 = "1m2snlpkn962ab77sxpamc3y4b4ib441h166xgzh8pq60m90ddya";
+    };
+    mavenDeps = [ bootstrapMavenClean23Jar bootstrapMavenEnforcer10alpha4Jar bootstrapMavenPlugin243Jar bootstrapMavenRemoteResources10Jar bootstrapMavenResources23Jar apacheParent5 mavenParent11 mavenPlugins13 ];
+    m2Path = "/org/apache/maven/plugins/maven-install-plugin/2.3";
+  };
+
   mavenInstall231 = mavenInstallGen {
     name = "maven-install-plugin-2.3.1";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
index 7c6a66a08f11..149b2b6e01a4 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
@@ -1,6 +1,17 @@
 { fetchmaven, fetchurl }:
 
 rec {
+  mavenPlugin243Jar = fetchmaven {
+    version = "2.4.3";
+    name = "bootstrap-maven-plugin-plugin-jar-2.4.3";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-plugin-plugin/2.4.3/maven-plugin-plugin-2.4.3.jar";
+      sha256 = "052mb7kaljyqhzr06m5q3zx2gj37rsv18hyp6bwmfc67dc02wan6";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.4.3";
+    m2File = "maven-plugin-plugin-2.4.3.jar";
+  };
+
   mavenPlugin251Jar = fetchmaven {
     version = "2.5.1";
     name = "bootstrap-maven-plugin-plugin-jar-2.5.1";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
index 09a564cb70cc..5b0694c9d142 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
@@ -1,6 +1,17 @@
 { fetchmaven, fetchurl }:
 
 rec {
+  mavenResources23Jar = fetchmaven {
+    version = "2.3";
+    name = "bootstrap-maven-resources-plugin-jar-2.3";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-resources-plugin/2.3/maven-resources-plugin-2.3.jar";
+      sha256 = "0s6hpnyl6qh94zkl6775np64aykab056h5nl0a2gwgzvjn0w63lk";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.3";
+    m2File = "maven-resources-plugin-2.3.jar";
+  };
+
   mavenResources26Jar = fetchmaven {
     version = "2.6";
     name = "bootstrap-maven-resources-plugin-jar-2.6";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
index 0f46c9b78afd..57446f2dc610 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
@@ -35,7 +35,7 @@ rec {
       rev = 1724719;
       sha256 = "0p245nwwgsnmmqrfb62bhqg01nnz4ig1jr275sslyykhx04qwf5v";
     };
-    mavenDeps = [ bootstrapMavenEnforcer101Jar bootstrapMavenPlugin28Jar bootstrapMavenRemoteResources121Jar apacheParent10 mavenParent21 mavenPlugins22 ];
+    mavenDeps = [ bootstrapMavenEnforcer101Jar bootstrapMavenPlugin28Jar bootstrapMavenRemoteResources121Jar apacheParent10 mavenParent21 mavenPlugins22 plexusComponentMetadata154 ];
     m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.1";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/plexus-component-metadata/default.nix b/pkgs/development/java-modules/maven-plugins/plexus-component-metadata/default.nix
new file mode 100644
index 000000000000..7825d4aa97e3
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/plexus-component-metadata/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchgit, mavenbuild, fetchmaven, fetchurl, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  plexusComponentMetadataGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = http://codehaus-plexus.github.io/plexus-containers/plexus-component-metadata/;
+      description = "A Maven plugin to generate Plexus descriptors from source tags and class annotations.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  plexusComponentMetadata154 = plexusComponentMetadataGen {
+    name = "plexus-component-metadata-1.5.4";
+    src = fetchgit {
+      url = "git://github.com/codehaus-plexus/plexus-containers.git";
+      rev = "refs/tags/plexus-containers-1.5.4";
+      sha256 = "1vkx2niig1zfkskifflj7y2rl6v4pajqp8h434jaxv33d45qpvci";
+    };
+    mavenDeps = [ bootstrapMavenClean24Jar mavenInstall23 plexusParent205 ];
+    m2Path = "/org/codehaus/plexus/plexus-component-metadata/1.5.4";
+  };
+}
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 4002a9c7fd11..37b35c316339 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -321,6 +321,17 @@ rec {
     m2File = "maven-plugins-12.pom";
   };
 
+  mavenPlugins13 = fetchmaven {
+    version = 13;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-13/pom.xml";
+      sha256 = "1ywhhds68nq52p6kfxq1a3py80dj8f0qyx4nh835v1197a9ccy6n";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/13";
+    m2File = "maven-plugins-13.pom";
+  };
+
   mavenPlugins14 = fetchmaven {
     version = 14;
     name = "maven-plugins";
@@ -431,6 +442,17 @@ rec {
     m2File = "maven-plugin-tools-3.1.pom";
   };
 
+  plexusParent205 = fetchmaven {
+    version = "2.0.5";
+    name = "plexus-pom-2.0.5";
+    src = fetchurl rec {
+      url = "https://raw.githubusercontent.com/sonatype/plexus-pom/plexus-2.0.5/pom.xml";
+      sha256 = "0882f9y732q5nb7c39ysv6rs744hcmqz2s66nqcyn3ckxdn8y655";
+    };
+    m2Path = "org/codehaus/plexus/plexus/2.0.5";
+    m2File = "plexus-2.0.5.pom";
+  };
+
   wagon10beta2 = fetchmaven {
     version = "1.0-beta2";
     name = "wagon";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58727c32f45e..a1e6d61426e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4317,6 +4317,7 @@ let
   mavenPlugins = {
     bootstrapMavenClean = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix { };
     bootstrapMavenClean23Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean23Jar;
+    bootstrapMavenClean24Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean24Jar;
     bootstrapMavenClean241Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean241Jar;
     bootstrapMavenClean241Pom = self.mavenPlugins.bootstrapMavenClean.mavenClean241Pom;
     bootstrapMavenClean25Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean25Jar;
@@ -4329,6 +4330,7 @@ let
     bootstrapMavenEnforcer101Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer101Jar;
 
     bootstrapMavenPlugin = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix { };
+    bootstrapMavenPlugin243Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin243Jar;
     bootstrapMavenPlugin251Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin251Jar;
     bootstrapMavenPlugin26Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin26Jar;
     bootstrapMavenPlugin28Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin28Jar;
@@ -4343,6 +4345,7 @@ let
     bootstrapMavenRemoteResources13Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources13Jar;
 
     bootstrapMavenResources = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix { };
+    bootstrapMavenResources23Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources23Jar;
     bootstrapMavenResources26Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources26Jar;
 
     bootstrapModelloMaven = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix { };
@@ -4365,6 +4368,7 @@ let
     mavenEnforcer101 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer101;
 
     mavenInstallGen = callPackage ../development/java-modules/maven-plugins/maven-install-plugin { };
+    mavenInstall23 = self.mavenPlugins.mavenInstallGen.mavenInstall23;
     mavenInstall231 = self.mavenPlugins.mavenInstallGen.mavenInstall231;
 
     mavenPluginGen = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin { };
@@ -4396,6 +4400,9 @@ let
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
     modelloMavenPlugin141 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin141;
 
+    plexusComponentMetadataGen = callPackage ../development/java-modules/maven-plugins/plexus-component-metadata { };
+    plexusComponentMetadata154 = self.mavenPlugins.plexusComponentMetadataGen.plexusComponentMetadata154;
+
     wagonWebdavGen = callPackage ../development/java-modules/maven-plugins/wagon-webdav { };
     wagonWebdav10beta2 = self.mavenPlugins.wagonWebdavGen.wagonWebdav10beta2;
   };
