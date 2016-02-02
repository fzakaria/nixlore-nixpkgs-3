From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] Add maven-compiler-plugin
Date: Tue, 02 Feb 2016 15:16:00 +0000
Message-ID: <12770.patch.a581b81262d7@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/a581b81262d79ced5234a3ce8767e7b444698fdb
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-compiler-plugin/default.nix         | 30 ++++++++++++
 .../maven-plugin-plugin/bootstrap.nix         | 11 +++++
 .../maven-plugin-plugin/default.nix           | 11 +++++
 .../bootstrap.nix                             | 48 +++++++++++--------
 .../maven-remote-resources-plugin/default.nix | 13 ++++-
 .../maven-resources-plugin/bootstrap.nix      | 14 ++++++
 .../maven-site-plugin/default.nix             | 11 +++++
 .../modello-maven-plugin/bootstrap.nix        | 25 ++++++++++
 pkgs/development/java-modules/poms.nix        | 44 +++++++++++++++++
 pkgs/top-level/all-packages.nix               | 15 ++++++
 10 files changed, 202 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
new file mode 100644
index 000000000000..8c531e47b69c
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenCompilerGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-compiler-plugin/;
+      description = "The Compiler Plugin is used to compile the sources of your project.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenCompiler31 = mavenCompilerGen {
+    name = "maven-compiler-plugin-3.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-compiler-plugin-3.1/";
+      rev = 1724719;
+      sha256 = "1zg6f41rkwh873v9sqifmgc3n8j4higk3fwipyhpks3nfkk01q21";
+    };
+    mavenDeps = [ apacheParent13 mavenParent23 mavenPlugins24 mavenRemoteResources14 ];
+    m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/3.1";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
index 66cdfbe8d038..7c6a66a08f11 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
@@ -22,4 +22,15 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.6";
     m2File = "maven-plugin-plugin-2.6.jar";
   };
+
+  mavenPlugin28Jar = fetchmaven {
+    version = "2.8";
+    name = "bootstrap-maven-plugin-plugin-jar-2.8";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-plugin-plugin/2.8/maven-plugin-plugin-2.8.jar";
+      sha256 = "03kp6qknsls7iy5p56aa33l8sih66mjx3cwjalmw94j515nrnim9";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.8";
+    m2File = "maven-plugin-plugin-2.8.jar";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
index 1167d2a53f0d..a4cf6ce6454e 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
@@ -71,4 +71,15 @@ rec {
     mavenDeps = [ bootstrapMavenEnforcer10Jar bootstrapMavenRemoteResources11Jar apacheParent9 mavenParent19 mavenPlugin27 mavenPlugins20 ];
     m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.8";
   };
+
+  mavenPlugin31 = mavenPluginGen {
+    name = "maven-plugin-plugin-3.1";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-3.1/maven-plugin-plugin/";
+      rev = 1724719;
+      sha256 = "1g25r101szzj3ac8zg44jsx6pm4jip592zq0kc34y7qjgn98wmw0";
+    };
+    mavenDeps = [ bootstrapMavenRemoteResources121Jar apacheParent10 mavenParent21 mavenPluginTools31 mavenSite31 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.1";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
index 99edd1eb6291..3da9b08fc892 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
@@ -23,6 +23,28 @@ rec {
     m2File = "maven-remote-resources-plugin-1.0.jar";
   };
 
+  mavenRemoteResources11Jar = fetchmaven {
+    version = "1.1";
+    name = "bootstrap-maven-remote-resources-plugin-jar-1.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.1/maven-remote-resources-plugin-1.1.jar";
+      sha256 = "0vhwbwggj28755xk924kj1jnrqnqqi73rb3i1pd5q5998xcb3a4x";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.1";
+    m2File = "maven-remote-resources-plugin-1.1.jar";
+  };
+
+  mavenRemoteResources11Pom = fetchmaven {
+    version = "1.1";
+    name = "bootstrap-maven-remote-resources-plugin-pom-1.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.1/maven-remote-resources-plugin-1.1.pom";
+      sha256 = "0gvz7z5hzbnn1jpgw5g3620rhp8zqckqzzd9vvwq7l74drq6dgd8";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.1";
+    m2File = "maven-remote-resources-plugin-1.1.pom";
+  };
+
   mavenRemoteResources121Jar = fetchmaven {
     version = "1.2.1";
     name = "bootstrap-maven-remote-resources-plugin-jar-1.2.1";
@@ -45,26 +67,14 @@ rec {
     m2File = "maven-remote-resources-plugin-1.2.1.pom";
   };
 
-  mavenRemoteResources11Jar = fetchmaven {
-    version = "1.1";
-    name = "bootstrap-maven-remote-resources-plugin-jar-1.1";
-    src = fetchurl rec {
-      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.1/maven-remote-resources-plugin-1.1.jar";
-      sha256 = "0vhwbwggj28755xk924kj1jnrqnqqi73rb3i1pd5q5998xcb3a4x";
-    };
-    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.1";
-    m2File = "maven-remote-resources-plugin-1.1.jar";
-  };
-
-  mavenRemoteResources11Pom = fetchmaven {
-    version = "1.1";
-    name = "bootstrap-maven-remote-resources-plugin-pom-1.1";
+  mavenRemoteResources13Jar = fetchmaven {
+    version = "1.3";
+    name = "bootstrap-maven-remote-resources-plugin-jar-1.3";
     src = fetchurl rec {
-      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.1/maven-remote-resources-plugin-1.1.pom";
-      sha256 = "0gvz7z5hzbnn1jpgw5g3620rhp8zqckqzzd9vvwq7l74drq6dgd8";
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.3/maven-remote-resources-plugin-1.3.jar";
+      sha256 = "1c6j009492737j90ifmf1zk5rnjlgv5fgndvwcbn36ir4qn0808r";
     };
-    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.1";
-    m2File = "maven-remote-resources-plugin-1.1.pom";
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.3";
+    m2File = "maven-remote-resources-plugin-1.3.jar";
   };
-
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
index a61cd923bec0..a26192589448 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
@@ -35,7 +35,7 @@ rec {
       rev = 1723938;
       sha256 = "03ndkaglcr50jh9pj8587q17kjb13nd7097r05mxykh07ap906c1";
     };
-    mavenDeps = [ bootstrapMavenRemoteResources10alpha6Jar apacheParent4 mavenParent7 mavenPlugins10 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenRemoteResources10alpha6Jar bootstrapMavenResources26Jar bootstrapModelloMaven10alpha15Jar apacheParent4 mavenCompiler31 mavenParent7 mavenPlugins10 ];
     m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-beta-2";
   };
 
@@ -82,4 +82,15 @@ rec {
     mavenDeps = [ bootstrapMavenRemoteResources121Jar bootstrapMavenEnforcer101Jar apacheParent10 mavenParent21 mavenPlugin28 mavenPlugins22 ];
     m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.3";
   };
+
+  mavenRemoteResources14 = mavenRemoteResourcesGen {
+    name = "maven-remote-resources-plugin-1.4";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-remote-resources-plugin-1.4/";
+      rev = 1723938;
+      sha256 = "0zhl2mlmsqnmwffwdnc2yyw1s22833vzbj91jq39hjyamc72my45";
+    };
+    mavenDeps = [ bootstrapMavenEnforcer101Jar bootstrapMavenRemoteResources13Jar bootstrapModelloMaven141Jar apacheParent11 mavenParent22 mavenPlugin31 mavenPlugins23 ];
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.4";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
new file mode 100644
index 000000000000..09a564cb70cc
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
@@ -0,0 +1,14 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenResources26Jar = fetchmaven {
+    version = "2.6";
+    name = "bootstrap-maven-resources-plugin-jar-2.6";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-resources-plugin/2.6/maven-resources-plugin-2.6.jar";
+      sha256 = "19lci1jq5jfcw0p8rwlkp44xrfb36jdrmydwza8syadhnnc1pg87";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.6";
+    m2File = "maven-resources-plugin-2.6.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
index 474fd8a35df9..0f46c9b78afd 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
@@ -27,4 +27,15 @@ rec {
     mavenDeps = [ apacheParent6 apacheParent7 apacheParent9 bootstrapMavenEnforcer10Jar bootstrapMavenEnforcer10Pom mavenEnforcerParent10Pom mavenParent13 mavenParent16 mavenParent17 mavenPlugins14 mavenPlugins18 mavenPlugin26 bootstrapMavenRemoteResources11Pom bootstrapMavenRemoteResources11Jar ];
     m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.0-beta-3";
   };
+
+  mavenSite31 = mavenSiteGen {
+    name = "maven-site-plugin-3.1";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-site-plugin-3.1/";
+      rev = 1724719;
+      sha256 = "0p245nwwgsnmmqrfb62bhqg01nnz4ig1jr275sslyykhx04qwf5v";
+    };
+    mavenDeps = [ bootstrapMavenEnforcer101Jar bootstrapMavenPlugin28Jar bootstrapMavenRemoteResources121Jar apacheParent10 mavenParent21 mavenPlugins22 ];
+    m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.1";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix
new file mode 100644
index 000000000000..999081a50af0
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix
@@ -0,0 +1,25 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  bootstrapModelloMaven10alpha15Jar = fetchmaven {
+    version = "1.0-alpha-15";
+    name = "bootstrap-modello-maven-plugin-jar-1.0-alpha-15";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/codehaus/modello/modello-maven-plugin/1.0-alpha-15/modello-maven-plugin-1.0-alpha-15.jar";
+      sha256 = "0f6xw8anpnsvdkdcl4yqs5fhiwvbqyyyri3f14cyyd4yg5b0d8i4";
+    };
+    m2Path = "/org/codehaus/modello/modello-maven-plugin/1.0-alpha-15";
+    m2File = "modello-maven-plugin-1.0-alpha-15.jar";
+  };
+
+  bootstrapModelloMaven141Jar = fetchmaven {
+    version = "1.4.1";
+    name = "bootstrap-modello-maven-plugin-jar-1.4.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/codehaus/modello/modello-maven-plugin/1.4.1/modello-maven-plugin-1.4.1.jar";
+      sha256 = "1n25qfk99v5cnfy0fwbq27znakcibiy3zwykp200v0ci4c72wx8m";
+    };
+    m2Path = "/org/codehaus/modello/modello-maven-plugin/1.4.1";
+    m2File = "modello-maven-plugin-1.4.1.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index f3c35ae3b2b0..4002a9c7fd11 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -101,6 +101,17 @@ rec {
     m2File = "apache-11.pom";
   };
 
+  apacheParent13 = fetchmaven {
+    version = 13;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/13/apache-13.pom";
+      sha256 = "07c4yg52q1qiz2b982pcsiwf9ahmpil4jy7lpqvi5m0z6sq3slgz";
+    };
+    m2Path = "org/apache/apache/13";
+    m2File = "apache-13.pom";
+  };
+
   mavenEnforcerParent10Pom = fetchmaven {
     version = "1.0";
     name = "maven-enforcer";
@@ -255,6 +266,17 @@ rec {
     m2File = "maven-parent-22.pom";
   };
 
+  mavenParent23 = fetchmaven {
+    version = 23;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-23/pom.xml";
+      sha256 = "118nah9ig7kmqvwh84qma54d4dk8w29cqlya3sqdf2wyvlg509al";
+    };
+    m2Path = "org/apache/maven/maven-parent/23";
+    m2File = "maven-parent-23.pom";
+  };
+
   mavenPlugins8 = fetchmaven {
     version = 8;
     name = "maven-plugins";
@@ -387,6 +409,28 @@ rec {
     m2File = "maven-plugins-23.pom";
   };
 
+  mavenPlugins24 = fetchmaven {
+    version = 24;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-24/pom.xml";
+      sha256 = "0mly2jydjqf455mic36hcjz2cx6682icw5wfz3v9ia6ifaykifmz";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/24";
+    m2File = "maven-plugins-24.pom";
+  };
+
+  mavenPluginTools31 = fetchmaven {
+    version = "3.1";
+    name = "maven-plugin-tools";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-3.1/pom.xml";
+      sha256 = "1v5bcspzanm5km7gh1b9i5dz0ycgrxmkggk2kmwiahcigi0j4d7a";
+    };
+    m2Path = "org/apache/maven/plugin-tools/maven-plugin-tools/3.1";
+    m2File = "maven-plugin-tools-3.1.pom";
+  };
+
   wagon10beta2 = fetchmaven {
     version = "1.0-beta2";
     name = "wagon";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca4a9cf34b87..58727c32f45e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4331,6 +4331,7 @@ let
     bootstrapMavenPlugin = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix { };
     bootstrapMavenPlugin251Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin251Jar;
     bootstrapMavenPlugin26Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin26Jar;
+    bootstrapMavenPlugin28Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin28Jar;
 
     bootstrapMavenRemoteResources = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
     bootstrapMavenRemoteResources10alpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
@@ -4339,6 +4340,14 @@ let
     bootstrapMavenRemoteResources11Pom = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources11Pom;
     bootstrapMavenRemoteResources121Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources121Jar;
     bootstrapMavenRemoteResources121Pom = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources121Pom;
+    bootstrapMavenRemoteResources13Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources13Jar;
+
+    bootstrapMavenResources = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix { };
+    bootstrapMavenResources26Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources26Jar;
+
+    bootstrapModelloMaven = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix { };
+    bootstrapModelloMaven10alpha15Jar = self.mavenPlugins.bootstrapModelloMaven.bootstrapModelloMaven10alpha15Jar;
+    bootstrapModelloMaven141Jar = self.mavenPlugins.bootstrapModelloMaven.bootstrapModelloMaven141Jar;
 
     mavenCleanGen = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin { };
     mavenClean22 = self.mavenPlugins.mavenCleanGen.mavenClean22;
@@ -4346,6 +4355,9 @@ let
     mavenClean24 = self.mavenPlugins.mavenCleanGen.mavenClean24;
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
+    mavenCompilerGen = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin { };
+    mavenCompiler31 = self.mavenPlugins.mavenCompilerGen.mavenCompiler31;
+
     mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
     mavenEnforcer10alpha4 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10alpha4;
     mavenEnforcer10beta1 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10beta1;
@@ -4361,6 +4373,7 @@ let
     mavenPlugin26 = self.mavenPlugins.mavenPluginGen.mavenPlugin26;
     mavenPlugin27 = self.mavenPlugins.mavenPluginGen.mavenPlugin27;
     mavenPlugin28 = self.mavenPlugins.mavenPluginGen.mavenPlugin28;
+    mavenPlugin31 = self.mavenPlugins.mavenPluginGen.mavenPlugin31;
 
     mavenResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin { };
     mavenResources23 = self.mavenPlugins.mavenResourcesGen.mavenResources23;
@@ -4373,9 +4386,11 @@ let
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
     mavenRemoteResources121 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121;
     mavenRemoteResources13 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources13;
+    mavenRemoteResources14 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources14;
 
     mavenSiteGen = callPackage ../development/java-modules/maven-plugins/maven-site-plugin { };
     mavenSite30beta3 = self.mavenPlugins.mavenSiteGen.mavenSite30beta3;
+    mavenSite31 = self.mavenPlugins.mavenSiteGen.mavenSite31;
 
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
