From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] Add maven-install-plugin
Date: Tue, 02 Feb 2016 15:15:51 +0000
Message-ID: <12770.patch.05c79bae0699@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/05c79bae0699407bf86de2eb41ad4645f5ddbe51
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-enforcer-plugin/default.nix         | 13 +++++++-
 .../maven-install-plugin/default.nix          | 30 +++++++++++++++++++
 pkgs/development/java-modules/poms.nix        | 22 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 4 files changed, 68 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
index a045dd76c2ab..e8e30fd70b92 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
@@ -17,6 +17,17 @@ rec {
     };
   };
 
+  mavenEnforcer10 = mavenEnforcerGen {
+    name = "maven-enforcer-plugin-1.0";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/enforcer/tags/enforcer-1.0/";
+      rev = 1724719;
+      sha256 = "1ph1qlcxpbrc00cmfc0aqdjv9n4v5qmlswgvk9c4l6fhd7jv8i3d";
+    };
+    mavenDeps = [ apacheParent6 apacheParent7 mavenParent13 mavenParent17 mavenPlugins14 mavenRemoteResources11Jar mavenRemoteResources11Pom ];
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0";
+  };
+
   mavenEnforcer101 = mavenEnforcerGen {
     name = "maven-enforcer-plugin-1.0.1";
     src = fetchsvn {
@@ -24,7 +35,7 @@ rec {
       rev = 1724719;
       sha256 = "1j2v6ib0528kc9yzd5v0brza610ck3hi838p6g80f8mqzdxv9wp9";
     };
-    mavenDeps = [ apacheParent6 apacheParent9 mavenClean241Jar mavenClean241Pom mavenParent13 mavenParent16 mavenParent19 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Jar mavenRemoteResources11Pom ];
+    mavenDeps = [ apacheParent6 apacheParent9 mavenClean241Jar mavenClean241Pom mavenInstall231 mavenParent13 mavenParent16 mavenParent19 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Jar mavenRemoteResources11Pom ];
     m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0.1";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
new file mode 100644
index 000000000000..27f31c02bdaa
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenInstallGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-install-plugin/;
+      description = "The Install Plugin is used during the install phase to add artifact(s) to the local repository. The Install Plugin uses the information in the POM (groupId, artifactId, version) to determine the proper location for the artifact within the local repository.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenInstall231 = mavenInstallGen {
+    name = "maven-install-plugin-2.3.1";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-install-plugin-2.3.1/";
+      rev = 1724719;
+      sha256 = "0xi565jf7jv9iymna0ps8rqgswfb4fx3fmf9smwd0ynl0c8050q2";
+    };
+    mavenDeps = [ apacheParent6 apacheParent9 mavenEnforcer10 mavenParent13 mavenParent16 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
+    m2Path = "/org/apache/maven/plugins/maven-install-plugin/2.3.1";
+  };
+}
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 2451b9667f0a..daf3c4edb980 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -46,6 +46,17 @@ rec {
     m2File = "apache-6.pom";
   };
 
+  apacheParent7 = fetchmaven {
+    version = 7;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/7/apache-7.pom";
+      sha256 = "09bc9gxpi3pnb2gf4jhzfm418s1ks6b79w6v4grckb9knhfwx5qk";
+    };
+    m2Path = "org/apache/apache/7";
+    m2File = "apache-7.pom";
+  };
+
   apacheParent9 = fetchmaven {
     version = 9;
     name = "apache-parent";
@@ -123,6 +134,17 @@ rec {
     m2File = "maven-parent-16.pom";
   };
 
+  mavenParent17 = fetchmaven {
+    version = 17;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-17/pom.xml";
+      sha256 = "0bzcr59hqqiaivz1pi7vjkfaan5qlc6k2rkhvwi4q28dasajacln";
+    };
+    m2Path = "org/apache/maven/maven-parent/17";
+    m2File = "maven-parent-17.pom";
+  };
+
   mavenParent19 = fetchmaven {
     version = 19;
     name = "maven-parent";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ac8d2ff2c05..98e529dd9f0f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4303,8 +4303,12 @@ let
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
     mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
+    mavenEnforcer10 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10;
     mavenEnforcer101 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer101;
 
+    mavenInstallGen = callPackage ../development/java-modules/maven-plugins/maven-install-plugin { };
+    mavenInstall231 = self.mavenPlugins.mavenInstallGen.mavenInstall231;
+
     mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
     mavenRemoteResources10 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10;
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
