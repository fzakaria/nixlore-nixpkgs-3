From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] Split off bootstrapping, add maven-enforcer
Date: Tue, 02 Feb 2016 15:15:50 +0000
Message-ID: <12770.patch.d337ac783e61@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/d337ac783e61bec9f1a06d2f9bbfd12b6f12075d
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-clean-plugin/bootstrap.nix          | 25 ++++++++
 .../maven-clean-plugin/default.nix            |  2 +-
 .../maven-enforcer-plugin/default.nix         | 30 ++++++++++
 .../bootstrap.nix                             | 59 +++++++++++++++++++
 .../maven-remote-resources-plugin/default.nix | 23 --------
 pkgs/development/java-modules/poms.nix        | 22 +++++++
 pkgs/top-level/all-packages.nix               | 15 ++++-
 7 files changed, 151 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
new file mode 100644
index 000000000000..410aeb200325
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
@@ -0,0 +1,25 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenClean241Jar = fetchmaven {
+    version = "2.4.1";
+    name = "maven-clean-plugin-jar";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-clean-plugin/2.4.1/maven-clean-plugin-2.4.1.jar";
+      sha256 = "1jl96cwydk8dcfvyabbywygg5lqza3vgnndqh60drd4kngvax615";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.4.1";
+    m2File = "maven-clean-plugin-2.4.1.jar";
+  };
+
+  mavenClean241Pom = fetchmaven {
+    version = "2.4.1";
+    name = "maven-clean-plugin-pom";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-clean-plugin/2.4.1/maven-clean-plugin-2.4.1.pom";
+      sha256 = "0swwg1yd7zxv904l5b7v2qbyd862q4amlxmxxk59z3caw3cxjhd0";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.4.1";
+    m2File = "maven-clean-plugin-2.4.1.pom";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
index 0e7fd589caf6..4f385046efdd 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "1cq1cy6jwc89k3wr3gnpvgxh8rvslssk5bm28wbb1i5cydfk6rid";
     };
-    mavenDeps = [  apacheParent10 mavenParent21 mavenPlugins22 mavenRemoteResources121Jar ];
+    mavenDeps = [  apacheParent9 apacheParent10 mavenEnforcer101 mavenParent19 mavenPlugins19 mavenParent21 mavenPlugins22 mavenRemoteResources121Jar mavenRemoteResources121Pom ];
     m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.5";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
new file mode 100644
index 000000000000..a045dd76c2ab
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenEnforcerGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = http://maven.apache.org/enforcer/maven-enforcer-plugin/;
+      description = "The Enforcer plugin provides goals to control certain environmental constraints such as Maven version, JDK version and OS family along with many more standard rules and user created rules.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenEnforcer101 = mavenEnforcerGen {
+    name = "maven-enforcer-plugin-1.0.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/enforcer/tags/1.0.1/";
+      rev = 1724719;
+      sha256 = "1j2v6ib0528kc9yzd5v0brza610ck3hi838p6g80f8mqzdxv9wp9";
+    };
+    mavenDeps = [ apacheParent6 apacheParent9 mavenClean241Jar mavenClean241Pom mavenParent13 mavenParent16 mavenParent19 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Jar mavenRemoteResources11Pom ];
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0.1";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
new file mode 100644
index 000000000000..64e4cf4fca91
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
@@ -0,0 +1,59 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenRemoteResourcesAlpha6Jar = fetchmaven {
+    version = "1.0-alpha-6";
+    name = "maven-remote-resources-plugin-jar";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6/maven-remote-resources-plugin-1.0-alpha-6.jar";
+      sha256 = "1193xrrxcy9xgva89vvarw65q3gskzpgj0ysw9qqvb65pa6fk2wr";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6";
+    m2File = "maven-remote-resources-plugin-1.0-alpha-6.jar";
+  };
+
+  mavenRemoteResources121Jar = fetchmaven {
+    version = "1.2.1";
+    name = "maven-remote-resources-plugin-jar";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1/maven-remote-resources-plugin-1.2.1.jar";
+      sha256 = "1kw6s4znp52q2y1l9k6wn6vxmcs9xas4mnmd748lhily9hanmi95";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1";
+    m2File = "maven-remote-resources-plugin-1.2.1.jar";
+  };
+
+  mavenRemoteResources121Pom = fetchmaven {
+    version = "1.2.1";
+    name = "maven-remote-resources-plugin-pom";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1/maven-remote-resources-plugin-1.2.1.pom";
+      sha256 = "1sr907vvgswljazviabs5vwyw6kb3kywxzrcqvqwlr3gj8x6bj9v";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1";
+    m2File = "maven-remote-resources-plugin-1.2.1.pom";
+  };
+
+  mavenRemoteResources11Jar = fetchmaven {
+    version = "1.1";
+    name = "maven-remote-resources-plugin-jar";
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
+    name = "maven-remote-resources-plugin-pom";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.1/maven-remote-resources-plugin-1.1.pom";
+      sha256 = "0gvz7z5hzbnn1jpgw5g3620rhp8zqckqzzd9vvwq7l74drq6dgd8";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.1";
+    m2File = "maven-remote-resources-plugin-1.1.pom";
+  };
+
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
index c7ed9f16048f..65dd131f7912 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/default.nix
@@ -17,29 +17,6 @@ rec {
     };
   };
 
-  # We need the JARs directly for bootstrapping
-  mavenRemoteResourcesAlpha6Jar = fetchmaven {
-    version = "1.0-alpha-6";
-    name = "maven-remote-resources-plugin";
-    src = fetchurl rec {
-      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6/maven-remote-resources-plugin-1.0-alpha-6.jar";
-      sha256 = "1193xrrxcy9xgva89vvarw65q3gskzpgj0ysw9qqvb65pa6fk2wr";
-    };
-    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0-alpha-6";
-    m2File = "maven-remote-resources-plugin-1.0-alpha-6.jar";
-  };
-
-  mavenRemoteResources121Jar = fetchmaven {
-    version = "1.2.1";
-    name = "maven-remote-resources-plugin";
-    src = fetchurl rec {
-      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1/maven-remote-resources-plugin-1.2.1.jar";
-      sha256 = "1kw6s4znp52q2y1l9k6wn6vxmcs9xas4mnmd748lhily9hanmi95";
-    };
-    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.2.1";
-    m2File = "maven-remote-resources-plugin-1.2.1.jar";
-  };
-
   mavenRemoteResourcesAlpha6 = mavenRemoteResourcesGen {
     name = "maven-remote-resources-plugin-1.0-alpha-6";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index fbd78a6dfdce..2451b9667f0a 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -112,6 +112,17 @@ rec {
     m2File = "maven-parent-13.pom";
   };
 
+  mavenParent16 = fetchmaven {
+    version = 16;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-16/pom.xml";
+      sha256 = "0v40bkhd3d0fbg5hpnc83fgj55999zgdnl2b8rjjc4ihc0gqzdlz";
+    };
+    m2Path = "org/apache/maven/maven-parent/16";
+    m2File = "maven-parent-16.pom";
+  };
+
   mavenParent19 = fetchmaven {
     version = 19;
     name = "maven-parent";
@@ -167,6 +178,17 @@ rec {
     m2File = "maven-plugins-14.pom";
   };
 
+  mavenPlugins18 = fetchmaven {
+    version = 18;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-18/pom.xml";
+      sha256 = "0ag1xvl93irhmpnih10096pn1iqx1y7mc613ywdd6ci6magn1kc4";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/18";
+    m2File = "maven-plugins-18.pom";
+  };
+
   mavenPlugins19 = fetchmaven {
     version = 19;
     name = "maven-plugins";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 600c2102109b..4ac8d2ff2c05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4295,14 +4295,27 @@ let
   };
 
   mavenPlugins = {
+    mavenCleanBootstrap = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix { };
+    mavenClean241Jar = self.mavenPlugins.mavenCleanBootstrap.mavenClean241Jar;
+    mavenClean241Pom = self.mavenPlugins.mavenCleanBootstrap.mavenClean241Pom;
+
     mavenCleanGen = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin { };
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
+    mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
+    mavenEnforcer101 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer101;
+
     mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
     mavenRemoteResources10 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10;
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
     mavenRemoteResources121 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121;
-    mavenRemoteResources121Jar = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources121Jar;
+
+    mavenRemoteResourcesBootstrap = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
+    mavenRemoteResourcesAlpha6Jar = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResourcesAlpha6Jar;
+    mavenRemoteResources11Jar = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources11Jar;
+    mavenRemoteResources11Pom = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources11Pom;
+    mavenRemoteResources121Jar = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources121Jar;
+    mavenRemoteResources121Pom = self.mavenPlugins.mavenRemoteResourcesBootstrap.mavenRemoteResources121Pom;
 
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
