From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] Add Maven Jar Plugin
Date: Tue, 02 Feb 2016 15:16:09 +0000
Message-ID: <12770.patch.8a9003b241d2@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/8a9003b241d27e31e3beb05f376d5893eb1ca8c8
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-compiler-plugin/bootstrap.nix       | 11 ++++
 .../maven-jar-plugin/default.nix              | 41 ++++++++++++++
 .../maven-resources-plugin/bootstrap.nix      | 11 ++++
 .../maven-site-plugin/default.nix             | 11 ++++
 .../maven-surefire-plugin/bootstrap.nix       | 25 +++++++++
 .../maven-surefire-plugin/default.nix         | 35 +++++++++++-
 pkgs/development/java-modules/poms.nix        | 56 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               | 14 +++++
 8 files changed, 202 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/bootstrap.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
index ded250cda159..d4b74502d3ad 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
@@ -12,6 +12,17 @@ rec {
     m2File = "maven-compiler-plugin-2.0.2.jar";
   };
 
+  mavenCompiler232Jar = fetchmaven {
+    version = "2.3.2";
+    name = "bootstrap-maven-compiler-plugin-jar-2.3.2";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-compiler-plugin/2.3.2/maven-compiler-plugin-2.3.2.jar";
+      sha256 = "1c7qin86xv4wnjmk0i7chh7878ijc0bnnwni1vbvmzfa0b7vic7x";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.3.2";
+    m2File = "maven-compiler-plugin-2.3.2.jar";
+  };
+
   mavenCompiler31Jar = fetchmaven {
     version = "3.1";
     name = "bootstrap-maven-compiler-plugin-jar-3.1";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
new file mode 100644
index 000000000000..eca309689bd1
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenJarGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/plugins/maven-jar-plugin/;
+      description = "This plugin provides the capability to build jars";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenJar231 = mavenJarGen {
+    name = "maven-jar-plugin-2.3.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-jar-plugin-2.3.1/";
+      rev = 1724719;
+      sha256 = "1zm4sh9j0ghnng8lyc7qmhi0p7jf6ns8zvmrdfmq9r5s91xgbbgz";
+    };
+    mavenDeps = [  ];
+    m2Path = "/org/apache/maven/plugins/maven-jar-plugin/2.3.1";
+  };
+
+  mavenJar24 = mavenJarGen {
+    name = "maven-jar-plugin-2.4";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-jar-plugin-2.4/";
+      rev = 1724719;
+      sha256 = "0s3xs4qjlnvfw7q3s6b152lhqvr69698xdh7pzi4dirkhlrfn063";
+    };
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenEnforcer101Jar bootstrapMavenPlugin28Jar bootstrapMavenRemoteResources121Jar bootstrapMavenResources25Jar apacheParent10 mavenParent21 mavenPlugins22 mavenSurefire29 ];
+    m2Path = "/org/apache/maven/plugins/maven-jar-plugin/2.4";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
index 19961c43809f..f7ac5b4cf78d 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix
@@ -23,6 +23,17 @@ rec {
     m2File = "maven-resources-plugin-2.4.3.jar";
   };
 
+  mavenResources25Jar = fetchmaven {
+    version = "2.5";
+    name = "bootstrap-maven-resources-plugin-jar-2.5";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-resources-plugin/2.5/maven-resources-plugin-2.5.jar";
+      sha256 = "1x4srw9q2bix17l5bfqnn92dw8mwgr2riz1mgmmh3amd5kc9267x";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-resources-plugin/2.5";
+    m2File = "maven-resources-plugin-2.5.jar";
+  };
+
   mavenResources26Jar = fetchmaven {
     version = "2.6";
     name = "bootstrap-maven-resources-plugin-jar-2.6";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
index 57446f2dc610..3b3d404190de 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
@@ -17,6 +17,17 @@ rec {
     };
   };
 
+  mavenSite22 = mavenSiteGen {
+    name = "maven-site-plugin-2.2";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-site-plugin-2.2/";
+      rev = 1724719;
+      sha256 = "0y3zgfpzvn5f633nanngn3v4g02gys2avx8hpx6q7v26ml4b7zh5";
+    };
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenEnforcer10Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar bootstrapMavenSurefire272Jar apacheParent9 mavenJar231 mavenParent16 mavenPlugins18 ];
+    m2Path = "/org/apache/maven/plugins/maven-site-plugin/2.2";
+  };
+
   mavenSite30beta3 = mavenSiteGen {
     name = "maven-site-plugin-3.0-beta-3";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/bootstrap.nix
new file mode 100644
index 000000000000..1be23ce4a797
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/bootstrap.nix
@@ -0,0 +1,25 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenSurefire23Jar = fetchmaven {
+    version = "2.3";
+    name = "bootstrap-maven-surefire-plugin-jar-2.3";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-surefire-plugin/2.3/maven-surefire-plugin-2.3.jar";
+      sha256 = "1afn5yyv61myl48dqgpzxw142475y9vahz3gs8ikcsdh5v3vln9l";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.3";
+    m2File = "maven-surefire-plugin-2.3.jar";
+  };
+
+  mavenSurefire272Jar = fetchmaven {
+    version = "2.7.2";
+    name = "bootstrap-maven-surefire-plugin-jar-2.7.2";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-surefire-plugin/2.7.2/maven-surefire-plugin-2.7.2.jar";
+      sha256 = "0kp8a56mfzk7qwc48y1fp3fxgh1rwgz623hs4617f9v53dnbgx24";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.7.2";
+    m2File = "maven-surefire-plugin-2.7.2.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
index 31f8d08f7154..8fe5a1d92e2a 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-surefire-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "0ivnnv9w58fgcxngbwd3npsakc9cn8qlzcd13lyhzyc6nkdw9f3b";
     };
-    mavenDeps = [ surefireParent23 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenCompiler31Jar bootstrapMavenPlugin32Jar bootstrapMavenResources26Jar bootstrapMavenSurefire23Jar apacheParent3 mavenJar24 mavenParent5 surefireParent23 ];
     m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.3";
   };
 
@@ -49,4 +49,37 @@ rec {
     mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenCompiler31Jar bootstrapMavenPlugin32Jar bootstrapMavenRemoteResources10alpha6Jar bootstrapMavenResources26Jar apacheParent4 mavenParent7 mavenSurefire231 surefireParent243 ];
     m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.4.3";
   };
+
+  mavenSurefire272 = mavenSurefireGen {
+    name = "maven-surefire-plugin-2.7.2";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.7.2/maven-surefire-plugin/";
+      rev = 1724719;
+      sha256 = "1wiqaclskaq6d9gsm1mpq5g83nhi1pyb11sbc9dccfqamfahpb7i";
+    };
+    mavenDeps = [ bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar apacheParent8 mavenParent18 mavenSite22 surefireParent272 ];
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.7.2";
+  };
+
+  mavenSurefire28 = mavenSurefireGen {
+    name = "maven-surefire-plugin-2.8";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.8/maven-surefire-plugin/";
+      rev = 1724719;
+      sha256 = "068zid0binxg517bhkmbv3fr3h62sgyw543x0lzsgigj0yd4hz9w";
+    };
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenPlugin27Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar apacheParent9 mavenParent19 mavenSurefire272 surefireParent28 ];
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.8";
+  };
+
+  mavenSurefire29 = mavenSurefireGen {
+    name = "maven-surefire-plugin-2.9";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.9/maven-surefire-plugin/";
+      rev = 1724719;
+      sha256 = "10c7md5lbl78g6yixii6fia5s09nx3agk5xiz0ds7994axv6cgly";
+    };
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenPlugin28Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar apacheParent9 mavenParent19 mavenSurefire28 surefireParent29 ];
+    m2Path = "/org/apache/maven/plugins/maven-surefire-plugin/2.9";
+  };
 }
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 4d1d3dc01af7..4d1b23e61bc4 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -1,6 +1,5 @@
 { fetchmaven, fetchurl }:
 
-
 rec {
   apacheCommonsParent24 = fetchmaven {
     version = 24;
@@ -68,6 +67,17 @@ rec {
     m2File = "apache-7.pom";
   };
 
+  apacheParent8 = fetchmaven {
+    version = 8;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/8/apache-8.pom";
+      sha256 = "07id266pgmvd092y3zkvmxx1nd3lz58347zh366mvwd6grj0alcy";
+    };
+    m2Path = "org/apache/apache/8";
+    m2File = "apache-8.pom";
+  };
+
   apacheParent9 = fetchmaven {
     version = 9;
     name = "apache-parent";
@@ -233,6 +243,17 @@ rec {
     m2File = "maven-parent-17.pom";
   };
 
+  mavenParent18 = fetchmaven {
+    version = 18;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-18/pom.xml";
+      sha256 = "1fylyndpdhzgawrx1zhigl17kxywvnqa6sw6g9ay6sw9hjj1fl84";
+    };
+    m2Path = "org/apache/maven/maven-parent/18";
+    m2File = "maven-parent-18.pom";
+  };
+
   mavenParent19 = fetchmaven {
     version = 19;
     name = "maven-parent";
@@ -497,6 +518,39 @@ rec {
     m2File = "surefire-2.4.3.pom";
   };
 
+  surefireParent272 = fetchmaven {
+    version = "2.7.2";
+    name = "surefire-pom-2.7.2";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.7.2/pom.xml";
+      sha256 = "1wsr23f38viz14md090k0f6p6rq7mkn89d9yssngi25zf90j7dlf";
+    };
+    m2Path = "org/apache/maven/surefire/surefire/2.7.2";
+    m2File = "surefire-2.7.2.pom";
+  };
+
+  surefireParent28 = fetchmaven {
+    version = "2.8";
+    name = "surefire-pom-2.8";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.8/pom.xml";
+      sha256 = "00zvjjlbrwb43710dkp4km9j2vsf153w9q80dy5ra06x6fq0yd1w";
+    };
+    m2Path = "org/apache/maven/surefire/surefire/2.8";
+    m2File = "surefire-2.8.pom";
+  };
+
+  surefireParent29 = fetchmaven {
+    version = "2.9";
+    name = "surefire-pom-2.9";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/surefire/tags/surefire-2.9/pom.xml";
+      sha256 = "1pz20f5lfwnamgbr51hdy7gj0zpk0gs8c4zgidkkwpi39qssjkxy";
+    };
+    m2Path = "org/apache/maven/surefire/surefire/2.9";
+    m2File = "surefire-2.9.pom";
+  };
+
   wagon10beta2 = fetchmaven {
     version = "1.0-beta2";
     name = "wagon";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7334da9c3392..1fbc661e79ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4324,6 +4324,7 @@ let
 
     bootstrapMavenCompiler = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix { };
     bootstrapMavenCompiler202Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler202Jar;
+    bootstrapMavenCompiler232Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler232Jar;
     bootstrapMavenCompiler31Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler31Jar;
 
     bootstrapMavenEnforcer = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
@@ -4354,11 +4355,16 @@ let
     bootstrapMavenResources = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix { };
     bootstrapMavenResources23Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources23Jar;
     bootstrapMavenResources243Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources243Jar;
+    bootstrapMavenResources25Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources25Jar;
     bootstrapMavenResources26Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources26Jar;
 
     bootstrapMavenSite = callPackage ../development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix { };
     bootstrapMavenSite31Jar = self.mavenPlugins.bootstrapMavenSite.mavenSite31Jar;
 
+    bootstrapMavenSurefire = callPackage ../development/java-modules/maven-plugins/maven-surefire-plugin/bootstrap.nix { };
+    bootstrapMavenSurefire23Jar = self.mavenPlugins.bootstrapMavenSurefire.mavenSurefire23Jar;
+    bootstrapMavenSurefire272Jar = self.mavenPlugins.bootstrapMavenSurefire.mavenSurefire272Jar;
+
     bootstrapModelloMaven = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix { };
     bootstrapModelloMaven10alpha15Jar = self.mavenPlugins.bootstrapModelloMaven.modelloMaven10alpha15Jar;
     bootstrapModelloMaven141Jar = self.mavenPlugins.bootstrapModelloMaven.modelloMaven141Jar;
@@ -4386,6 +4392,10 @@ let
     mavenInstall23 = self.mavenPlugins.mavenInstallGen.mavenInstall23;
     mavenInstall231 = self.mavenPlugins.mavenInstallGen.mavenInstall231;
 
+    mavenJarGen = callPackage ../development/java-modules/maven-plugins/maven-jar-plugin { };
+    mavenJar231 = self.mavenPlugins.mavenJarGen.mavenJar231;
+    mavenJar24 = self.mavenPlugins.mavenJarGen.mavenJar24;
+
     mavenPluginGen = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin { };
     mavenPlugin243 = self.mavenPlugins.mavenPluginGen.mavenPlugin243;
     mavenPlugin251 = self.mavenPlugins.mavenPluginGen.mavenPlugin251;
@@ -4411,6 +4421,7 @@ let
     mavenRemoteResources14 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources14;
 
     mavenSiteGen = callPackage ../development/java-modules/maven-plugins/maven-site-plugin { };
+    mavenSite22 = self.mavenPlugins.mavenSiteGen.mavenSite22;
     mavenSite30beta3 = self.mavenPlugins.mavenSiteGen.mavenSite30beta3;
     mavenSite31 = self.mavenPlugins.mavenSiteGen.mavenSite31;
 
@@ -4418,6 +4429,9 @@ let
     mavenSurefire23 = self.mavenPlugins.mavenSurefireGen.mavenSurefire23;
     mavenSurefire231 = self.mavenPlugins.mavenSurefireGen.mavenSurefire231;
     mavenSurefire243 = self.mavenPlugins.mavenSurefireGen.mavenSurefire243;
+    mavenSurefire272 = self.mavenPlugins.mavenSurefireGen.mavenSurefire272;
+    mavenSurefire28 = self.mavenPlugins.mavenSurefireGen.mavenSurefire28;
+    mavenSurefire29 = self.mavenPlugins.mavenSurefireGen.mavenSurefire29;
 
     modelloMavenGen = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin { };
     modelloMavenPlugin10Alpha15 = self.mavenPlugins.modelloMavenGen.modelloMavenPlugin10Alpha15;
