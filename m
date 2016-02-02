From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] Add surefire plugin
Date: Tue, 02 Feb 2016 15:16:06 +0000
Message-ID: <12770.patch.9162edd2065c@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/9162edd2065c2488ab2e985ba175ed26e91c0e0f
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-clean-plugin/default.nix            | 11 +++++++
 .../maven-compiler-plugin/bootstrap.nix       | 11 +++++++
 .../maven-compiler-plugin/default.nix         | 22 ++++++++++++++
 .../maven-plugin-plugin/bootstrap.nix         | 22 ++++++++++++++
 .../maven-plugin-plugin/default.nix           |  2 +-
 .../maven-resources-plugin/bootstrap.nix      | 11 +++++++
 .../maven-resources-plugin/default.nix        | 22 ++++++++++++++
 .../maven-site-plugin/bootstrap.nix           | 14 +++++++++
 .../maven-surefire-plugin/default.nix         | 30 +++++++++++++++++++
 pkgs/development/java-modules/poms.nix        | 11 +++++++
 pkgs/top-level/all-packages.nix               | 14 +++++++++
 11 files changed, 169 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
index 16125f5c14a5..14d22845764e 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
@@ -50,6 +50,17 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.4";
   };
 
+  mavenClean241 = mavenCleanGen {
+    name = "maven-clean-plugin-2.4.1";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-clean-plugin-2.4.1/";
+      rev = 1724719;
+      sha256 = "02hz8659nv9lma9vgrhzlbbg0qjvc52xqsqmhws2wyn089gi8k7y";
+    };
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenEnforcer10Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar apacheParent9 mavenParent16 mavenPlugins18 mavenResources243 ];
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.4.1";
+  };
+
   mavenClean25 = mavenCleanGen {
     name = "maven-clean-plugin-2.5";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
index 6c6a865cdc6f..ded250cda159 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
@@ -1,6 +1,17 @@
 { fetchmaven, fetchurl }:
 
 rec {
+  mavenCompiler202Jar = fetchmaven {
+    version = "2.0.2";
+    name = "bootstrap-maven-compiler-plugin-jar-2.0.2";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-compiler-plugin/2.0.2/maven-compiler-plugin-2.0.2.jar";
+      sha256 = "0vlv46098lrjgsxm8acmydmpx60xh95bkn5jyhjvnli1k7s8drkk";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.0.2";
+    m2File = "maven-compiler-plugin-2.0.2.jar";
+  };
+
   mavenCompiler31Jar = fetchmaven {
     version = "3.1";
     name = "bootstrap-maven-compiler-plugin-jar-3.1";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
index 413b0fd6f494..3491131334bd 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
@@ -28,6 +28,28 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.0.2";
   };
 
+  mavenCompiler21 = mavenCompilerGen {
+    name = "maven-compiler-plugin-2.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-compiler-plugin-2.1/";
+      rev = 1724719;
+      sha256 = "1z2hmayxyj79a1g16y079lp1dmd434x6rn7jcw5k5sysqnr00irf";
+    };
+    mavenDeps = [ bootstrapMavenClean23Jar bootstrapMavenCompiler202Jar bootstrapMavenEnforcer10beta1Jar bootstrapMavenPlugin251Jar bootstrapMavenRemoteResources10Jar bootstrapMavenResources23Jar apacheParent6 mavenParent15 mavenPlugins16 mavenSurefire243 ];
+    m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.1";
+  };
+
+  mavenCompiler232 = mavenCompilerGen {
+    name = "maven-compiler-plugin-2.3.2";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-compiler-plugin-2.3.2/";
+      rev = 1724719;
+      sha256 = "14lqkj1y13m73x91x7gbzmzrnjvd3j6j5pxlcjbba8v4nayxbz9i";
+    };
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenEnforcer10Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar apacheParent9 mavenCompiler21 mavenParent16 mavenPlugins18 ];
+    m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.3.2";
+  };
+
   mavenCompiler31 = mavenCompilerGen {
     name = "maven-compiler-plugin-3.1";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
index 149b2b6e01a4..fff3d71e5196 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix
@@ -34,6 +34,17 @@ rec {
     m2File = "maven-plugin-plugin-2.6.jar";
   };
 
+  mavenPlugin27Jar = fetchmaven {
+    version = "2.7";
+    name = "bootstrap-maven-plugin-plugin-jar-2.7";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-plugin-plugin/2.7/maven-plugin-plugin-2.7.jar";
+      sha256 = "155cphfjyy82rwya30pb34klsq49gr91aakvivl0f9cg1rs25qvc";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.7";
+    m2File = "maven-plugin-plugin-2.7.jar";
+  };
+
   mavenPlugin28Jar = fetchmaven {
     version = "2.8";
     name = "bootstrap-maven-plugin-plugin-jar-2.8";
@@ -44,4 +55,15 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.8";
     m2File = "maven-plugin-plugin-2.8.jar";
   };
+
+  mavenPlugin31Jar = fetchmaven {
+    version = "3.1";
+    name = "bootstrap-maven-plugin-plugin-jar-3.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-plugin-plugin/3.1/maven-plugin-plugin-3.1.jar";
+      sha256 = "131dyxh8f5l5ygflf6j1yr3wnzzjnkvlhil04a4k77ld5k0dycv6";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.1";
+    m2File = "maven-plugin-plugin-3.1.jar";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
index 72451f6fdbd9..f50b95a8ff84 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
@@ -90,7 +90,7 @@ rec {
       rev = 1724719;
       sha256 = "1dv59q4i6rf7yd70zqzl5k0k9dd0rd7g4jimhaasvd5iz9jy2lpc";
     };
-    mavenDeps = [ bootstrapMavenRemoteResources13Jar apacheParent11 mavenParent22 mavenPluginTools32 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenEnforcer101Jar bootstrapMavenPlugin31Jar bootstrapMavenRemoteResources13Jar bootstrapMavenSite31Jar bootstrapModelloMaven141Jar apacheParent11 mavenParent22 mavenPluginTools32 mavenResources25 ];
     m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.2";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
index 5b0694c9d142..19961c43809f 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
@@ -12,6 +12,17 @@ rec {
     m2File = "maven-resources-plugin-2.3.jar";
   };
 
+  mavenResources243Jar = fetchmaven {
+    version = "2.4.3";
+    name = "bootstrap-maven-resources-plugin-jar-2.4.3";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-resources-plugin/2.4.3/maven-resources-plugin-2.4.3.jar";
+      sha256 = "0a7mk1l043iajyv4x4lymlfsl569rhscamp8x3ng6vsrdpb6720l";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.4.3";
+    m2File = "maven-resources-plugin-2.4.3.jar";
+  };
+
   mavenResources26Jar = fetchmaven {
     version = "2.6";
     name = "bootstrap-maven-resources-plugin-jar-2.6";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix
index 079df8bfa021..044215e31223 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/default.nix
@@ -28,6 +28,28 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.3";
   };
 
+  mavenResources243 = mavenResourcesGen {
+    name = "maven-resources-plugin-2.4.3";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-resources-plugin-2.4.3/";
+      rev = 1723938;
+      sha256 = "0d3mz9gr3cppk6gjysiaq427bmjia34i9mkzk1wbf35imjgsil4a";
+    };
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenEnforcer10Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar apacheParent9 mavenCompiler232 mavenParent16 mavenPlugins18 ];
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.4.3";
+  };
+
+  mavenResources25 = mavenResourcesGen {
+    name = "maven-resources-plugin-2.5";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-resources-plugin-2.5/";
+      rev = 1723938;
+      sha256 = "04rgy391qyzy4fqw9r3pbdqij3f3hygxa1sxxyz5jipvs7b14ndp";
+    };
+    mavenDeps = [ bootstrapMavenEnforcer10Jar bootstrapMavenPlugin27Jar bootstrapMavenRemoteResources11Jar apacheParent9 mavenClean241 mavenParent19 mavenPlugins19 ];
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.5";
+  };
+
   mavenResources26 = mavenResourcesGen {
     name = "maven-resources-plugin-2.6";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix
new file mode 100644
index 000000000000..90901ce2811d
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix
@@ -0,0 +1,14 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenSite31Jar = fetchmaven {
+    version = "3.1";
+    name = "bootstrap-maven-site-plugin-jar-3.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-site-plugin/3.1/maven-site-plugin-3.1.jar";
+      sha256 = "0dn3fq8r05nkmymb7fc0kahh0fkhpjhr91ccr1sc4bqz3g63878x";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.1";
+    m2File = "maven-site-plugin-3.1.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
new file mode 100644
index 000000000000..16f0f471bb8d
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenSurefireGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-compiler-plugin/;
+      description = "The Surefire Plugin is used during the test phase of the build lifecycle to execute the unit tests of an application";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenSurefire243 = mavenSurefireGen {
+    name = "maven-surefire-plugin-2.4.3";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.4.3/maven-surefire-plugin/";
+      rev = 1724719;
+      sha256 = "0f07rwfwb67dwywvfsd77qgyn3pafl1hm010j9wp3sy0ckyl13pm";
+    };
+    mavenDeps = [ surefireParent243 ];
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.4.3";
+  };
+}
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 243f29dd74c0..b850321e8ae0 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -464,6 +464,17 @@ rec {
     m2File = "plexus-2.0.5.pom";
   };
 
+  surefireParent243 = fetchmaven {
+    version = "2.4.3";
+    name = "surefire-pom-2.4.3";
+    src = fetchurl rec {
+      url = "https://raw.githubusercontent.com/sonatype/plexus-pom/plexus-2.0.5/pom.xml";
+      sha256 = "4882f9y732q5nb7c39ysv6rs744hcmqz2s66nqcyn3ckxdn8y655";
+    };
+    m2Path = "org/apache/maven/surefire/surefire/2.4.3";
+    m2File = "surefire-2.4.3.pom";
+  };
+
   wagon10beta2 = fetchmaven {
     version = "1.0-beta2";
     name = "wagon";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a5f0a6f930d..79477656bbc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4323,6 +4323,7 @@ let
     bootstrapMavenClean25Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean25Jar;
 
     bootstrapMavenCompiler = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix { };
+    bootstrapMavenCompiler202Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler202Jar;
     bootstrapMavenCompiler31Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler31Jar;
 
     bootstrapMavenEnforcer = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
@@ -4336,7 +4337,9 @@ let
     bootstrapMavenPlugin243Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin243Jar;
     bootstrapMavenPlugin251Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin251Jar;
     bootstrapMavenPlugin26Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin26Jar;
+    bootstrapMavenPlugin27Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin27Jar;
     bootstrapMavenPlugin28Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin28Jar;
+    bootstrapMavenPlugin31Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin31Jar;
 
     bootstrapMavenRemoteResources = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
     bootstrapMavenRemoteResources10alpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
@@ -4349,8 +4352,12 @@ let
 
     bootstrapMavenResources = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix { };
     bootstrapMavenResources23Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources23Jar;
+    bootstrapMavenResources243Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources243Jar;
     bootstrapMavenResources26Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources26Jar;
 
+    bootstrapMavenSite = callPackage ../development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix { };
+    bootstrapMavenSite31Jar = self.mavenPlugins.bootstrapMavenSite.mavenSite31Jar;
+
     bootstrapModelloMaven = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix { };
     bootstrapModelloMaven10alpha15Jar = self.mavenPlugins.bootstrapModelloMaven.bootstrapModelloMaven10alpha15Jar;
     bootstrapModelloMaven141Jar = self.mavenPlugins.bootstrapModelloMaven.bootstrapModelloMaven141Jar;
@@ -4359,10 +4366,12 @@ let
     mavenClean22 = self.mavenPlugins.mavenCleanGen.mavenClean22;
     mavenClean23 = self.mavenPlugins.mavenCleanGen.mavenClean23;
     mavenClean24 = self.mavenPlugins.mavenCleanGen.mavenClean24;
+    mavenClean241 = self.mavenPlugins.mavenCleanGen.mavenClean241;
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
     mavenCompilerGen = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin { };
     mavenCompiler202 = self.mavenPlugins.mavenCompilerGen.mavenCompiler202;
+    mavenCompiler232 = self.mavenPlugins.mavenCompilerGen.mavenCompiler232;
     mavenCompiler31 = self.mavenPlugins.mavenCompilerGen.mavenCompiler31;
 
     mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
@@ -4386,6 +4395,8 @@ let
 
     mavenResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin { };
     mavenResources23 = self.mavenPlugins.mavenResourcesGen.mavenResources23;
+    mavenResources243 = self.mavenPlugins.mavenResourcesGen.mavenResources243;
+    mavenResources25 = self.mavenPlugins.mavenResourcesGen.mavenResources25;
     mavenResources26 = self.mavenPlugins.mavenResourcesGen.mavenResources26;
 
     mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
@@ -4401,6 +4412,9 @@ let
     mavenSite30beta3 = self.mavenPlugins.mavenSiteGen.mavenSite30beta3;
     mavenSite31 = self.mavenPlugins.mavenSiteGen.mavenSite31;
 
+    mavenSurefireGen = callPackage ../development/java-modules/maven-plugins/maven-surefire-plugin { };
+    mavenSurefire243 = self.mavenPlugins.mavenSurefireGen.mavenSurefire243;
+
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
     modelloMavenPlugin141 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin141;
