From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] Bootstrap maven-compiler
Date: Tue, 02 Feb 2016 15:16:05 +0000
Message-ID: <12770.patch.e3af906b412d@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/e3af906b412d7f897a64dbbd30a1ef8a41821574
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-compiler-plugin/bootstrap.nix            | 14 ++++++++++++++
 .../maven-compiler-plugin/default.nix              |  2 +-
 .../maven-plugins/maven-plugin-plugin/default.nix  | 11 +++++++++++
 pkgs/development/java-modules/poms.nix             | 11 +++++++++++
 pkgs/top-level/all-packages.nix                    |  4 ++++
 5 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
new file mode 100644
index 000000000000..6c6a865cdc6f
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix
@@ -0,0 +1,14 @@
+{ fetchmaven, fetchurl }:
+
+rec {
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
index 09e61fb48b16..413b0fd6f494 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "18klzifbj6kkrj0a181hzp6j4kgfgh7paqla5h79l285dkr7i7sk";
     };
-    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenResources26Jar apacheParent3 mavenParent5 mavenPlugins8 ];
+    mavenDeps = [ bootstrapMavenClean25Jar bootstrapMavenCompiler31Jar bootstrapMavenResources26Jar apacheParent3 mavenParent5 mavenPlugin32 mavenPlugins8 ];
     m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.0.2";
   };
 
diff --git a/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-plugin-plugin/default.nix
index a4cf6ce6454e..72451f6fdbd9 100644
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
+    mavenDeps = [ bootstrapMavenRemoteResources13Jar apacheParent11 mavenParent22 mavenPluginTools32 ];
+    m2Path = "/org/apache/maven/plugins/maven-plugin-plugin/3.2";
+  };
 }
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
index c657d3695009..1a5f0a6f930d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4322,6 +4322,9 @@ let
     bootstrapMavenClean241Pom = self.mavenPlugins.bootstrapMavenClean.mavenClean241Pom;
     bootstrapMavenClean25Jar = self.mavenPlugins.bootstrapMavenClean.mavenClean25Jar;
 
+    bootstrapMavenCompiler = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin/bootstrap.nix { };
+    bootstrapMavenCompiler31Jar = self.mavenPlugins.bootstrapMavenCompiler.mavenCompiler31Jar;
+
     bootstrapMavenEnforcer = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
     bootstrapMavenEnforcer10alpha4Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10alpha4Jar;
     bootstrapMavenEnforcer10beta1Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10beta1Jar;
@@ -4379,6 +4382,7 @@ let
     mavenPlugin27 = self.mavenPlugins.mavenPluginGen.mavenPlugin27;
     mavenPlugin28 = self.mavenPlugins.mavenPluginGen.mavenPlugin28;
     mavenPlugin31 = self.mavenPlugins.mavenPluginGen.mavenPlugin31;
+    mavenPlugin32 = self.mavenPlugins.mavenPluginGen.mavenPlugin32;
 
     mavenResourcesGen = callPackage ../development/java-modules/maven-plugins/maven-resources-plugin { };
     mavenResources23 = self.mavenPlugins.mavenResourcesGen.mavenResources23;
