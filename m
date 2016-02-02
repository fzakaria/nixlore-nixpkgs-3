From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] Lots more progress
Date: Tue, 02 Feb 2016 15:16:04 +0000
Message-ID: <12770.patch.6b060cc624f2@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/6b060cc624f2d79dff7fc03355b1a3da894c119d
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-clean-plugin/default.nix            | 11 ++++++++
 .../maven-compiler-plugin/bootstrap.nix       | 25 +++++++++++++++++++
 .../maven-compiler-plugin/default.nix         | 24 +++++++++++++++++-
 .../maven-plugin-plugin/bootstrap.nix         | 22 ++++++++++++++++
 .../maven-plugin-plugin/default.nix           | 11 ++++++++
 .../maven-resources-plugin/bootstrap.nix      | 11 ++++++++
 .../maven-resources-plugin/default.nix        | 22 ++++++++++++++++
 .../maven-site-plugin/bootstrap.nix           | 14 +++++++++++
 .../modello-maven-plugin/bootstrap.nix        |  4 +--
 pkgs/development/java-modules/poms.nix        | 11 ++++++++
 pkgs/top-level/all-packages.nix               | 20 +++++++++++++--
 11 files changed, 170 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix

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
new file mode 100644
index 000000000000..ded250cda159
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
@@ -0,0 +1,25 @@
+{ fetchmaven, fetchurl }:
+
+rec {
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
+  mavenCompiler31Jar = fetchmaven {
+    version = "3.1";
+    name = "bootstrap-maven-compiler-plugin-jar-3.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-compiler-plugin/3.1/maven-compiler-plugin-3.1.jar";
+      sha256 = "1ih2qg9xa5zjwrmwkyqlx2vi2mncqihmlhaj3kih9yjbibc6qa32";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/3.1";
+    m2File = "maven-compiler-plugin-3.1.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
index 09e61fb48b16..f139653d3e2a 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
@@ -24,10 +24,32 @@ rec {
       rev = 1724719;
       sha256 = "18klzifbj6kkrj0a181hzp6j4kgfgh7paqla5h79l285dkr7i7sk";
     };
-    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenResources26Jar apacheParent3 mavenParent5 mavenPlugins8 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenCompiler31Jar bootstrapMavenResources26Jar apacheParent3 mavenParent5 mavenPlugin32 mavenPlugins8 ];
     m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.0.2";
   };
 
+  mavenCompiler21 = mavenCompilerGen {
+    name = "maven-compiler-plugin-2.1";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-compiler-plugin-2.1/";
+      rev = 1724719;
+      sha256 = "1z2hmayxyj79a1g16y079lp1dmd434x6rn7jcw5k5sysqnr00irf";
+    };
+    mavenDeps = [ bootstrapMavenClean23Jar bootstrapMavenCompiler202Jar bootstrapMavenEnforcer10beta1Jar bootstrapMavenPlugin251Jar bootstrapMavenRemoteResources10Jar bootstrapMavenResources23Jar apacheParent6 mavenParent15 mavenPlugins16 ];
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
index a4cf6ce6454e..f50b95a8ff84 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
@@ -82,4 +82,15 @@ rec {
     mavenDeps = [ bootstrapMavenRemoteResources121Jar apacheParent10 mavenParent21 mavenPluginTools31 mavenSite31 ];
     m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.1";
   };
+
+  mavenPlugin32 = mavenPluginGen {
+    name = "maven-plugin-plugin-3.2";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-3.2/maven-plugin-plugin/";
+      rev = 1724719;
+      sha256 = "1dv59q4i6rf7yd70zqzl5k0k9dd0rd7g4jimhaasvd5iz9jy2lpc";
+    };
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenEnforcer101Jar bootstrapMavenPlugin31Jar bootstrapMavenRemoteResources13Jar bootstrapMavenSite31Jar bootstrapModelloMaven141Jar apacheParent11 mavenParent22 mavenPluginTools32 mavenResources25 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.2";
+  };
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
diff --git a/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix
index 999081a50af0..280f674535a6 100644
--- a/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix
+++ b/pkgs/development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix
@@ -1,7 +1,7 @@
 { fetchmaven, fetchurl }:
 
 rec {
-  bootstrapModelloMaven10alpha15Jar = fetchmaven {
+  modelloMaven10alpha15Jar = fetchmaven {
     version = "1.0-alpha-15";
     name = "bootstrap-modello-maven-plugin-jar-1.0-alpha-15";
     src = fetchurl rec {
@@ -12,7 +12,7 @@ rec {
     m2File = "modello-maven-plugin-1.0-alpha-15.jar";
   };
 
-  bootstrapModelloMaven141Jar = fetchmaven {
+  modelloMaven141Jar = fetchmaven {
     version = "1.4.1";
     name = "bootstrap-modello-maven-plugin-jar-1.4.1";
     src = fetchurl rec {
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index 37b35c316339..243f29dd74c0 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -442,6 +442,17 @@ rec {
     m2File = "maven-plugin-tools-3.1.pom";
   };
 
+  mavenPluginTools32 = fetchmaven {
+    version = "3.2";
+    name = "maven-plugin-tools";
+    src = fetchurl rec {
+      url = "http://svn.apache.org/repos/asf/maven/plugin-tools/tags/maven-plugin-tools-3.2/pom.xml";
+      sha256 = "07wjr4irs3mq9qzs6z0jbww2f4abn0y6b30lqbzj41chmjlzkxrn";
+    };
+    m2Path = "org/apache/maven/plugin-tools/maven-plugin-tools/3.2";
+    m2File = "maven-plugin-tools-3.2.pom";
+  };
+
   plexusParent205 = fetchmaven {
     version = "2.0.5";
     name = "plexus-pom-2.0.5";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c657d3695009..90e2e41d8896 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4322,6 +4322,10 @@ let
     bootstrapMavenClean241Pom = self.mavenPlugins.bootstrapMavenClean.mavenClean241Pom;
     bootstrapMavenClean25Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean25Jar;
 
+    bootstrapMavenCompiler = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix { };
+    bootstrapMavenCompiler202Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler202Jar;
+    bootstrapMavenCompiler31Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler31Jar;
+
     bootstrapMavenEnforcer = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
     bootstrapMavenEnforcer10alpha4Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10alpha4Jar;
     bootstrapMavenEnforcer10beta1Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10beta1Jar;
@@ -4333,7 +4337,9 @@ let
     bootstrapMavenPlugin243Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin243Jar;
     bootstrapMavenPlugin251Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin251Jar;
     bootstrapMavenPlugin26Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin26Jar;
+    bootstrapMavenPlugin27Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin27Jar;
     bootstrapMavenPlugin28Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin28Jar;
+    bootstrapMavenPlugin31Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin31Jar;
 
     bootstrapMavenRemoteResources = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin/bootstrap.nix { };
     bootstrapMavenRemoteResources10alpha6Jar = self.mavenPlugins.bootstrapMavenRemoteResources.mavenRemoteResourcesAlpha6Jar;
@@ -4346,20 +4352,27 @@ let
 
     bootstrapMavenResources = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin/bootstrap.nix { };
     bootstrapMavenResources23Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources23Jar;
+    bootstrapMavenResources243Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources243Jar;
     bootstrapMavenResources26Jar = self.mavenPlugins.bootstrapMavenResources.mavenResources26Jar;
 
+    bootstrapMavenSite = callPackage ../development/java-modules/maven-plugins/maven-site-plugin/bootstrap.nix { };
+    bootstrapMavenSite31Jar = self.mavenPlugins.bootstrapMavenSite.mavenSite31Jar;
+
     bootstrapModelloMaven = callPackage ../development/java-modules/maven-plugins/modello-maven-plugin/bootstrap.nix { };
-    bootstrapModelloMaven10alpha15Jar = self.mavenPlugins.bootstrapModelloMaven.bootstrapModelloMaven10alpha15Jar;
-    bootstrapModelloMaven141Jar = self.mavenPlugins.bootstrapModelloMaven.bootstrapModelloMaven141Jar;
+    bootstrapModelloMaven10alpha15Jar = self.mavenPlugins.bootstrapModelloMaven.modelloMaven10alpha15Jar;
+    bootstrapModelloMaven141Jar = self.mavenPlugins.bootstrapModelloMaven.modelloMaven141Jar;
 
     mavenCleanGen = callPackage ../development/java-modules/maven-plugins/maven-clean-plugin { };
     mavenClean22 = self.mavenPlugins.mavenCleanGen.mavenClean22;
     mavenClean23 = self.mavenPlugins.mavenCleanGen.mavenClean23;
     mavenClean24 = self.mavenPlugins.mavenCleanGen.mavenClean24;
+    mavenClean241 = self.mavenPlugins.mavenCleanGen.mavenClean241;
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
     mavenCompilerGen = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin { };
     mavenCompiler202 = self.mavenPlugins.mavenCompilerGen.mavenCompiler202;
+    mavenCompiler21 = self.mavenPlugins.mavenCompilerGen.mavenCompiler21;
+    mavenCompiler232 = self.mavenPlugins.mavenCompilerGen.mavenCompiler232;
     mavenCompiler31 = self.mavenPlugins.mavenCompilerGen.mavenCompiler31;
 
     mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
@@ -4379,9 +4392,12 @@ let
     mavenPlugin27 = self.mavenPlugins.mavenPluginGen.mavenPlugin27;
     mavenPlugin28 = self.mavenPlugins.mavenPluginGen.mavenPlugin28;
     mavenPlugin31 = self.mavenPlugins.mavenPluginGen.mavenPlugin31;
+    mavenPlugin32 = self.mavenPlugins.mavenPluginGen.mavenPlugin32;
 
     mavenResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin { };
     mavenResources23 = self.mavenPlugins.mavenResourcesGen.mavenResources23;
+    mavenResources243 = self.mavenPlugins.mavenResourcesGen.mavenResources243;
+    mavenResources25 = self.mavenPlugins.mavenResourcesGen.mavenResources25;
     mavenResources26 = self.mavenPlugins.mavenResourcesGen.mavenResources26;
 
     mavenRemoteResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-remote-resources-plugin { };
