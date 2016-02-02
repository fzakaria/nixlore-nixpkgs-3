From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] Refactor bootstrapping
Date: Tue, 02 Feb 2016 15:15:56 +0000
Message-ID: <12770.patch.2f2e0ef42628@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/2f2e0ef426281eca54fcccc5c97263f660abb3aa
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-clean-plugin/bootstrap.nix          |  4 +--
 .../maven-clean-plugin/default.nix            |  2 +-
 .../maven-enforcer-plugin/bootstrap.nix       |  4 +--
 .../maven-enforcer-plugin/default.nix         |  4 +--
 .../maven-install-plugin/default.nix          |  2 +-
 .../bootstrap.nix                             | 10 +++----
 .../maven-remote-resources-plugin/default.nix |  2 +-
 .../maven-site-plugin/default.nix             |  2 +-
 pkgs/top-level/all-packages.nix               | 28 +++++++++----------
 9 files changed, 29 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
index 410aeb200325..ada568b60743 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
@@ -3,7 +3,7 @@
 rec {
   mavenClean241Jar = fetchmaven {
     version = "2.4.1";
-    name = "maven-clean-plugin-jar";
+    name = "bootstrap-maven-clean-plugin-jar-2.4.1";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-clean-plugin/2.4.1/maven-clean-plugin-2.4.1.jar";
       sha256 = "1jl96cwydk8dcfvyabbywygg5lqza3vgnndqh60drd4kngvax615";
@@ -14,7 +14,7 @@ rec {
 
   mavenClean241Pom = fetchmaven {
     version = "2.4.1";
-    name = "maven-clean-plugin-pom";
+    name = "bootstrap-maven-clean-plugin-pom-2.4.1";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-clean-plugin/2.4.1/maven-clean-plugin-2.4.1.pom";
       sha256 = "0swwg1yd7zxv904l5b7v2qbyd862q4amlxmxxk59z3caw3cxjhd0";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
index 4f385046efdd..afd0367fa41a 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "1cq1cy6jwc89k3wr3gnpvgxh8rvslssk5bm28wbb1i5cydfk6rid";
     };
-    mavenDeps = [  apacheParent9 apacheParent10 mavenEnforcer101 mavenParent19 mavenPlugins19 mavenParent21 mavenPlugins22 mavenRemoteResources121Jar mavenRemoteResources121Pom ];
+    mavenDeps = [  apacheParent9 apacheParent10 mavenEnforcer101 mavenParent19 mavenPlugins19 mavenParent21 mavenPlugins22 bootstrapMavenRemoteResources121Jar bootstrapMavenRemoteResources121Pom ];
     m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.5";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
index 4551d7a3ddef..cebdef8bfeb9 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
@@ -3,7 +3,7 @@
 rec {
   mavenEnforcer10Jar = fetchmaven {
     version = "1.0";
-    name = "maven-enforcer-plugin-jar";
+    name = "bootstrap-maven-enforcer-plugin-jar-1.0";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-enforcer-plugin/1.0/maven-enforcer-plugin-1.0.jar";
       sha256 = "0q5ys22z5s6k9fnvwhjas8g7y8szrxz3ap9fkswv9pslq7nrrwsn";
@@ -14,7 +14,7 @@ rec {
 
   mavenEnforcer10Pom = fetchmaven {
     version = "1.0";
-    name = "maven-enforcer-plugin-pom";
+    name = "bootstrap-maven-enforcer-plugin-pom-1.0";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-enforcer-plugin/1.0/maven-enforcer-plugin-1.0.pom";
       sha256 = "0i84r6cyskr6p5spk1fgkx2dm9fm4ss6ykgkzl4ly89kcrwdfzgg";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
index b7f4df64c628..8b15b18cf5fe 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "1ph1qlcxpbrc00cmfc0aqdjv9n4v5qmlswgvk9c4l6fhd7jv8i3d";
     };
-    mavenDeps = [ apacheParent6 apacheParent7 mavenParent13 mavenParent17 mavenPlugins14 mavenRemoteResources11Jar mavenRemoteResources11Pom mavenSite30beta3 ];
+    mavenDeps = [ apacheParent6 apacheParent7 mavenParent13 mavenParent17 mavenPlugins14 bootstrapMavenRemoteResources11Jar bootstrapMavenRemoteResources11Pom mavenSite30beta3 ];
     m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0";
   };
 
@@ -35,7 +35,7 @@ rec {
       rev = 1724719;
       sha256 = "1j2v6ib0528kc9yzd5v0brza610ck3hi838p6g80f8mqzdxv9wp9";
     };
-    mavenDeps = [ apacheParent6 apacheParent9 mavenClean241Jar mavenClean241Pom mavenInstall231 mavenParent13 mavenParent16 mavenParent19 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Jar mavenRemoteResources11Pom ];
+    mavenDeps = [ apacheParent6 apacheParent9 bootstrapMavenClean241Jar bootstrapMavenClean241Pom mavenInstall231 mavenParent13 mavenParent16 mavenParent19 mavenPlugins14 mavenPlugins18 bootstrapMavenRemoteResources11Jar bootstrapMavenRemoteResources11Pom ];
     m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0.1";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
index abad48594eae..6c3875630a35 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "0xi565jf7jv9iymna0ps8rqgswfb4fx3fmf9smwd0ynl0c8050q2";
     };
-    mavenDeps = [ apacheParent6 apacheParent9 mavenEnforcer10Pom mavenEnforcer10 mavenParent13 mavenParent16 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
+    mavenDeps = [ apacheParent6 apacheParent9 bootstrapMavenEnforcer10Pom mavenEnforcer10 mavenParent13 mavenParent16 mavenPlugins14 mavenPlugins18 bootstrapMavenRemoteResources11Pom bootstrapMavenRemoteResources11Jar ];
     m2Path = "/org/apache/maven/plugins/maven-install-plugin/2.3.1";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
index 64e4cf4fca91..51064e732699 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
@@ -3,7 +3,7 @@
 rec {
   mavenRemoteResourcesAlpha6Jar = fetchmaven {
     version = "1.0-alpha-6";
-    name = "maven-remote-resources-plugin-jar";
+    name = "bootstrap-maven-remote-resources-plugin-jar-1.0-alpha-6";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6/maven-remote-resources-plugin-1.0-alpha-6.jar";
       sha256 = "1193xrrxcy9xgva89vvarw65q3gskzpgj0ysw9qqvb65pa6fk2wr";
@@ -14,7 +14,7 @@ rec {
 
   mavenRemoteResources121Jar = fetchmaven {
     version = "1.2.1";
-    name = "maven-remote-resources-plugin-jar";
+    name = "bootstrap-maven-remote-resources-plugin-jar-1.2.1";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1/maven-remote-resources-plugin-1.2.1.jar";
       sha256 = "1kw6s4znp52q2y1l9k6wn6vxmcs9xas4mnmd748lhily9hanmi95";
@@ -25,7 +25,7 @@ rec {
 
   mavenRemoteResources121Pom = fetchmaven {
     version = "1.2.1";
-    name = "maven-remote-resources-plugin-pom";
+    name = "bootstrap-maven-remote-resources-plugin-pom-1.2.1";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1/maven-remote-resources-plugin-1.2.1.pom";
       sha256 = "1sr907vvgswljazviabs5vwyw6kb3kywxzrcqvqwlr3gj8x6bj9v";
@@ -36,7 +36,7 @@ rec {
 
   mavenRemoteResources11Jar = fetchmaven {
     version = "1.1";
-    name = "maven-remote-resources-plugin-jar";
+    name = "bootstrap-maven-remote-resources-plugin-jar-1.1";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.1/maven-remote-resources-plugin-1.1.jar";
       sha256 = "0vhwbwggj28755xk924kj1jnrqnqqi73rb3i1pd5q5998xcb3a4x";
@@ -47,7 +47,7 @@ rec {
 
   mavenRemoteResources11Pom = fetchmaven {
     version = "1.1";
-    name = "maven-remote-resources-plugin-pom";
+    name = "bootstrap-maven-remote-resources-plugin-pom-1.1";
     src = fetchurl rec {
       url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.1/maven-remote-resources-plugin-1.1.pom";
       sha256 = "0gvz7z5hzbnn1jpgw5g3620rhp8zqckqzzd9vvwq7l74drq6dgd8";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
index 65dd131f7912..24e46724bb3f 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1723938;
       sha256 = "1ri6bv79hvhdza6b5973gzw149rx611wcjvyvmz5n7ixkz9bplfa";
     };
-    mavenDeps = [ apacheParent4 mavenParent5 mavenPlugins8 mavenRemoteResourcesAlpha6Jar modelloMavenPlugin10Alpha15 ];
+    mavenDeps = [ apacheParent4 mavenParent5 mavenPlugins8 bootstrapMavenRemoteResourcesAlpha6Jar modelloMavenPlugin10Alpha15 ];
     m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6";
   };
 
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
index b72c5f8ac9cb..91a443d99627 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "0q4sm09vgvavf2ylhdsw9bn9ihmi5l1wv0hz9n8riiar5g0w960a";
     };
-    mavenDeps = [ apacheParent6 apacheParent7 apacheParent9 mavenEnforcer10Jar mavenEnforcer10Pom mavenEnforcerParent10Pom mavenParent13 mavenParent16 mavenParent17 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
+    mavenDeps = [ apacheParent6 apacheParent7 apacheParent9 bootstrapMavenEnforcer10Jar bootstrapMavenEnforcer10Pom mavenEnforcerParent10Pom mavenParent13 mavenParent16 mavenParent17 mavenPlugins14 mavenPlugins18 bootstrapMavenRemoteResources11Pom bootstrapMavenRemoteResources11Jar ];
     m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.0-beta-3";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5152b447f18..a9ef3d02901f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4315,9 +4315,20 @@ let
   };
 
   mavenPlugins = {
-    mavenCleanBootstrap = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix { };
-    mavenClean241Jar = self.mavenPlugins.mavenCleanBootstrap.mavenClean241Jar;
-    mavenClean241Pom = self.mavenPlugins.mavenCleanBootstrap.mavenClean241Pom;
+    bootstrapMavenClean = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix { };
+    bootstrapMavenClean241Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean241Jar;
+    bootstrapMavenClean241Pom = self.mavenPlugins.bootstrapMavenClean.mavenClean241Pom;
+
+    bootstrapMavenEnforcer = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
+    bootstrapMavenEnforcer10Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10Jar;
+    bootstrapMavenEnforcer10Pom = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10Pom;
+
+    bootstrapMavenRemoteResources = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
+    bootstrapMavenRemoteResourcesAlpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
+    bootstrapMavenRemoteResources11Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources11Jar;
+    bootstrapMavenRemoteResources11Pom = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources11Pom;
+    bootstrapMavenRemoteResources121Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources121Jar;
+    bootstrapMavenRemoteResources121Pom = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources121Pom;
 
     mavenCleanGen = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin { };
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
@@ -4326,10 +4337,6 @@ let
     mavenEnforcer10 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10;
     mavenEnforcer101 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer101;
 
-    mavenEnforcerBootstrap = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
-    mavenEnforcer10Jar = self.mavenPlugins.mavenEnforcerBootstrap.mavenEnforcer10Jar;
-    mavenEnforcer10Pom = self.mavenPlugins.mavenEnforcerBootstrap.mavenEnforcer10Pom;
-
     mavenInstallGen = callPackage ../development/java-modules/maven-plugins/maven-install-plugin { };
     mavenInstall231 = self.mavenPlugins.mavenInstallGen.mavenInstall231;
 
@@ -4338,13 +4345,6 @@ let
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
     mavenRemoteResources121 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121;
 
-    mavenRemoteResourcesBootstrap = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
-    mavenRemoteResourcesAlpha6Jar = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResourcesAlpha6Jar;
-    mavenRemoteResources11Jar = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources11Jar;
-    mavenRemoteResources11Pom = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources11Pom;
-    mavenRemoteResources121Jar = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources121Jar;
-    mavenRemoteResources121Pom = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources121Pom;
-
     mavenSiteGen = callPackage ../development/java-modules/maven-plugins/maven-site-plugin { };
     mavenSite30beta3 = self.mavenPlugins.mavenSiteGen.mavenSite30beta3;
 
