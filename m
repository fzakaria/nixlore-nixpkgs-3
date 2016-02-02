From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] More progress, added maven-plugin-plugin
Date: Tue, 02 Feb 2016 15:15:58 +0000
Message-ID: <12770.patch.cead5713528b@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/cead5713528b7f3cb319a3793d25ea36f3d92540
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/maven-build.nix |  7 ++-
 .../maven-clean-plugin/bootstrap.nix          | 11 ++++
 .../maven-clean-plugin/default.nix            | 24 +++++++-
 .../maven-enforcer-plugin/default.nix         | 22 ++++++++
 .../maven-plugin-plugin/default.nix           | 41 ++++++++++++++
 .../bootstrap.nix                             | 11 ++++
 .../maven-site-plugin/default.nix             |  2 +-
 pkgs/development/java-modules/poms.nix        | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  9 +++
 9 files changed, 178 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix

diff --git a/pkgs/development/java-modules/maven-build.nix b/pkgs/development/java-modules/maven-build.nix
index bc6ef86584bb..0366d162be17 100644
--- a/pkgs/development/java-modules/maven-build.nix
+++ b/pkgs/development/java-modules/maven-build.nix
@@ -7,10 +7,13 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInput = [ maven ] ++ mavenDeps;
 
+  find = if (builtins.length mavenDeps > 0) then ''find ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/") mavenDeps)} -type d -printf '%P\n' | xargs -I {} mkdir -vp $out/m2/{}'' else "";
+  copy = if (builtins.length mavenDeps > 0) then ''cp -rs ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/*") mavenDeps)} $out/m2'' else "";
+
   buildPhase = ''
     mkdir -p $out/m2/${m2Path}
-    find ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/") mavenDeps)} -type d -printf '%P\n' | xargs -I {} mkdir -vp $out/m2/{}
-    cp -rs ${builtins.foldl' (x: y: x + " " + y) "" (map (x: x + "/m2/*") mavenDeps)} $out/m2
+    ${find}
+    ${copy}
     echo "<settings><mirrors>\
     	<mirror><id>tmpm2</id><url>file://$out/m2</url><mirrorOf>*</mirrorOf></mirror></mirrors>\
     	<localRepository>$out/m2</localRepository></settings>" >> $out/m2/settings.xml
diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
index ada568b60743..46d0e06c997a 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix
@@ -22,4 +22,15 @@ rec {
     m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.4.1";
     m2File = "maven-clean-plugin-2.4.1.pom";
   };
+
+  mavenClean25Jar = fetchmaven {
+    version = "2.5";
+    name = "bootstrap-maven-clean-plugin-jar-2.5";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-clean-plugin/2.5/maven-clean-plugin-2.5.jar";
+      sha256 = "0wxg8yyz5jsy35pvjy5cwsbv4306q3gay1gyvwq604966qs34af2";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.5";
+    m2File = "maven-clean-plugin-2.5.jar";
+  };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
index afd0367fa41a..0e16487ba736 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-clean-plugin/default.nix
@@ -17,6 +17,28 @@ rec {
     };
   };
 
+  mavenClean22 = mavenCleanGen {
+    name = "maven-clean-plugin-2.2";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-clean-plugin-2.2/";
+      rev = 1724719;
+      sha256 = "0j01zbrrk7b2qaismgdazmgrcwyyv0ni2cc46awbgal9pcx54bqa";
+    };
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenRemoteResourcesAlpha6Jar apacheParent4 mavenParent7 mavenPlugins10 ];
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.2";
+  };
+
+  mavenClean23 = mavenCleanGen {
+    name = "maven-clean-plugin-2.3";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugins/tags/maven-clean-plugin-2.3/";
+      rev = 1724719;
+      sha256 = "0cj66xvf72871mcl80k37sc7zmzlrqwj4vygkp9pbn314d514hap";
+    };
+    mavenDeps = [ bootstrapMavenRemoteResources10Jar bootstrapMavenEnforcer10Jar apacheParent4 mavenEnforcer10alpha4 mavenParent9 mavenPlugins12 ];
+    m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.3";
+  };
+
   mavenClean25 = mavenCleanGen {
     name = "maven-clean-plugin-2.5";
     src = fetchsvn {
@@ -24,7 +46,7 @@ rec {
       rev = 1724719;
       sha256 = "1cq1cy6jwc89k3wr3gnpvgxh8rvslssk5bm28wbb1i5cydfk6rid";
     };
-    mavenDeps = [  apacheParent9 apacheParent10 mavenEnforcer101 mavenParent19 mavenPlugins19 mavenParent21 mavenPlugins22 bootstrapMavenRemoteResources121Jar bootstrapMavenRemoteResources121Pom ];
+    mavenDeps = [ apacheParent9 apacheParent10 mavenEnforcer101 mavenParent19 mavenPlugins19 mavenParent21 mavenPlugins22 bootstrapMavenRemoteResources121Jar bootstrapMavenRemoteResources121Pom ];
     m2Path = "/org/apache/maven/plugins/maven-clean-plugin/2.5";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
index 8b15b18cf5fe..635542bc0552 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/default.nix
@@ -17,6 +17,28 @@ rec {
     };
   };
 
+  mavenEnforcer10alpha4 = mavenEnforcerGen {
+    name = "maven-enforcer-plugin-1.0-alpha-4";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/enforcer/tags/enforcer-1.0-alpha-4/";
+      rev = 1724719;
+      sha256 = "0qg5r1b0c7fk5ypvz05m1cnfc4h86mphaj20flf5pwbr1kvglq76";
+    };
+    mavenDeps = [ bootstrapMavenRemoteResources10Jar apacheParent4 mavenClean22 mavenParent9 ];
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0-alpha-4";
+  };
+
+  mavenEnforcer10beta1 = mavenEnforcerGen {
+    name = "maven-enforcer-plugin-1.0-beta-1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/enforcer/tags/enforcer-1.0-beta-1/";
+      rev = 1724719;
+      sha256 = "158f2qsxcncymd80xk5x0whmi34r2fp5m2ln8lp2jj3vm96wy5ra";
+    };
+    mavenDeps = [ bootstrapMavenRemoteResources10Jar apacheParent5 mavenClean23 mavenParent11 ];
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0-beta-1";
+  };
+
   mavenEnforcer10 = mavenEnforcerGen {
     name = "maven-enforcer-plugin-1.0";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
new file mode 100644
index 000000000000..5eb6369d4040
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenPluginGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = http://maven.apache.org/plugin-tools/maven-plugin-plugin/;
+      description = "The Maven Plugin Plugin is used to create a Maven plugin descriptor for any Mojo's found in the source tree, to include in the JAR. It is also used to generate report files for the Mojos as well as for updating the plugin registry, the artifact metadata and generating a generic help goal.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenPlugin251 = mavenPluginGen {
+    name = "maven-plugin-plugin-2.5.1";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-2.5.1/maven-plugin-plugin/";
+      rev = 1724719;
+      sha256 = "0yrq6q4ckjfp310ki7dq8795f3hp21mjm02vh8iyv3xcfsnf1l9y";
+    };
+    mavenDeps = [ bootstrapMavenRemoteResources10Jar apacheParent6 mavenEnforcer10beta1 mavenParent13 mavenPlugins14 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.5.1";
+  };
+
+  mavenPlugin26 = mavenPluginGen {
+    name = "maven-plugin-plugin-2.6";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-2.6/maven-plugin-plugin/";
+      rev = 1724719;
+      sha256 = "12hawd6hniwn7k4yx5k425p2039fg4mb04lw499yx9i2yf6pbb99";
+    };
+    mavenDeps = [ apacheParent9 bootstrapMavenEnforcer10Jar bootstrapMavenRemoteResources11Jar mavenParent16 mavenPlugin251 mavenPlugins17 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/2.6";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
index 51064e732699..99edd1eb6291 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix
@@ -12,6 +12,17 @@ rec {
     m2File = "maven-remote-resources-plugin-1.0-alpha-6.jar";
   };
 
+  mavenRemoteResources10Jar = fetchmaven {
+    version = "1.0";
+    name = "bootstrap-maven-remote-resources-plugin-jar-1.0";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-remote-resources-plugin/1.0/maven-remote-resources-plugin-1.0.jar";
+      sha256 = "1s2h4z4xss7zmjz7jg9ia960kwgb1s7vcyc0wqs0fr6a8xkfqzhj";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-remote-resources-plugin/1.0";
+    m2File = "maven-remote-resources-plugin-1.0.jar";
+  };
+
   mavenRemoteResources121Jar = fetchmaven {
     version = "1.2.1";
     name = "bootstrap-maven-remote-resources-plugin-jar-1.2.1";
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
index 91a443d99627..474fd8a35df9 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "0q4sm09vgvavf2ylhdsw9bn9ihmi5l1wv0hz9n8riiar5g0w960a";
     };
-    mavenDeps = [ apacheParent6 apacheParent7 apacheParent9 bootstrapMavenEnforcer10Jar bootstrapMavenEnforcer10Pom mavenEnforcerParent10Pom mavenParent13 mavenParent16 mavenParent17 mavenPlugins14 mavenPlugins18 bootstrapMavenRemoteResources11Pom bootstrapMavenRemoteResources11Jar ];
+    mavenDeps = [ apacheParent6 apacheParent7 apacheParent9 bootstrapMavenEnforcer10Jar bootstrapMavenEnforcer10Pom mavenEnforcerParent10Pom mavenParent13 mavenParent16 mavenParent17 mavenPlugins14 mavenPlugins18 mavenPlugin26 bootstrapMavenRemoteResources11Pom bootstrapMavenRemoteResources11Jar ];
     m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.0-beta-3";
   };
 }
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index e7846c42f786..932368e4c4b3 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -35,6 +35,17 @@ rec {
     m2File = "apache-4.pom";
   };
 
+  apacheParent5 = fetchmaven {
+    version = 5;
+    name = "apache-parent";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/apache/5/apache-5.pom";
+      sha256 = "12dfsn6i149b0p941lppi26zv01q270czb7ylayqkcrrfh1sccqr";
+    };
+    m2Path = "org/apache/apache/5";
+    m2File = "apache-5.pom";
+  };
+
   apacheParent6 = fetchmaven {
     version = 6;
     name = "apache-parent";
@@ -123,6 +134,28 @@ rec {
     m2File = "maven-parent-7.pom";
   };
 
+  mavenParent9 = fetchmaven {
+    version = 9;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-9/pom.xml";
+      sha256 = "16f68dry12lwzqdjkan7zw7wyyqsj0isxb41sjnabv2si4sa7pa7";
+    };
+    m2Path = "org/apache/maven/maven-parent/9";
+    m2File = "maven-parent-9.pom";
+  };
+
+  mavenParent11 = fetchmaven {
+    version = 11;
+    name = "maven-parent";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/pom/tags/maven-parent-11/pom.xml";
+      sha256 = "1dyxv5jsrw71s18gi77jf7laf03l2ww0j29shmlp9cayhvw7vmsh";
+    };
+    m2Path = "org/apache/maven/maven-parent/11";
+    m2File = "maven-parent-11.pom";
+  };
+
   mavenParent13 = fetchmaven {
     version = 13;
     name = "maven-parent";
@@ -200,6 +233,17 @@ rec {
     m2File = "maven-plugins-10.pom";
   };
 
+  mavenPlugins12 = fetchmaven {
+    version = 12;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-12/pom.xml";
+      sha256 = "0gigvxlamvzwwwii4s0b4zml3cb85nkrmv1v0nicgqmcx1kngbzg";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/12";
+    m2File = "maven-plugins-12.pom";
+  };
+
   mavenPlugins14 = fetchmaven {
     version = 14;
     name = "maven-plugins";
@@ -211,6 +255,17 @@ rec {
     m2File = "maven-plugins-14.pom";
   };
 
+  mavenPlugins17 = fetchmaven {
+    version = 17;
+    name = "maven-plugins";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-plugins-17/pom.xml";
+      sha256 = "06kf5k3j3ygvsp6bl6vxg3i8bai6inaplvinapv11dhi2i5fybl7";
+    };
+    m2Path = "org/apache/maven/plugins/maven-plugins/17";
+    m2File = "maven-plugins-17.pom";
+  };
+
   mavenPlugins18 = fetchmaven {
     version = 18;
     name = "maven-plugins";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9ef3d02901f..ab3a9b82cf36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4318,6 +4318,7 @@ let
     bootstrapMavenClean = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin/bootstrap.nix { };
     bootstrapMavenClean241Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean241Jar;
     bootstrapMavenClean241Pom = self.mavenPlugins.bootstrapMavenClean.mavenClean241Pom;
+    bootstrapMavenClean25Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean25Jar;
 
     bootstrapMavenEnforcer = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
     bootstrapMavenEnforcer10Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10Jar;
@@ -4325,21 +4326,29 @@ let
 
     bootstrapMavenRemoteResources = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
     bootstrapMavenRemoteResourcesAlpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
+    bootstrapMavenRemoteResources10Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources10Jar;
     bootstrapMavenRemoteResources11Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources11Jar;
     bootstrapMavenRemoteResources11Pom = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources11Pom;
     bootstrapMavenRemoteResources121Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources121Jar;
     bootstrapMavenRemoteResources121Pom = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResources121Pom;
 
     mavenCleanGen = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin { };
+    mavenClean22 = self.mavenPlugins.mavenCleanGen.mavenClean22;
+    mavenClean23 = self.mavenPlugins.mavenCleanGen.mavenClean23;
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
     mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
+    mavenEnforcer10alpha4 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10alpha4;
+    mavenEnforcer10beta1 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10beta1;
     mavenEnforcer10 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10;
     mavenEnforcer101 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer101;
 
     mavenInstallGen = callPackage ../development/java-modules/maven-plugins/maven-install-plugin { };
     mavenInstall231 = self.mavenPlugins.mavenInstallGen.mavenInstall231;
 
+    mavenPluginGen = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin { };
+    mavenPlugin26 = self.mavenPlugins.mavenPluginGen.mavenPlugin26;
+
     mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
     mavenRemoteResources10 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources10;
     mavenRemoteResources11 = self.mavenPlugins.mavenRemoteResourcesGen.mavenRemoteResources11;
