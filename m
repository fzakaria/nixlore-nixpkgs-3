From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] maven compiler 2.0.2
Date: Tue, 02 Feb 2016 15:16:02 +0000
Message-ID: <12770.patch.077f4a7e3586@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/077f4a7e35861e1e367bd4631b370f03b0bf83ba
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-plugins/maven-compiler-plugin/default.nix   | 11 +++++++++++
 .../maven-plugins/maven-install-plugin/default.nix    |  2 +-
 pkgs/top-level/all-packages.nix                       |  1 +
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
index 8c531e47b69c..c7b157cb34f4 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-compiler-plugin/default.nix
@@ -17,6 +17,17 @@ rec {
     };
   };
 
+  mavenCompiler202 = mavenCompilerGen {
+    name = "maven-compiler-plugin-2.0.2";
+    src = fetchsvn {
+      url = "http://svn.apache.org/repos/asf/maven/plugins/tags/maven-compiler-plugin-2.0.2/";
+      rev = 1724719;
+      sha256 = "18klzifbj6kkrj0a181hzp6j4kgfgh7paqla5h79l285dkr7i7sk";
+    };
+    mavenDeps = [ mavenPlugins8 ];
+    m2Path = "/org/apache/maven/plugins/maven-compiler-plugin/2.0.2";
+  };
+
   mavenCompiler31 = mavenCompilerGen {
     name = "maven-compiler-plugin-3.1";
     src = fetchsvn {
diff --git a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
index afa1cd2d214c..211799afc4b3 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "1m2snlpkn962ab77sxpamc3y4b4ib441h166xgzh8pq60m90ddya";
     };
-    mavenDeps = [ bootstrapMavenClean23Jar bootstrapMavenEnforcer10alpha4Jar bootstrapMavenPlugin243Jar bootstrapMavenRemoteResources10Jar bootstrapMavenResources23Jar apacheParent5 mavenParent11 mavenPlugins13 ];
+    mavenDeps = [ bootstrapMavenClean23Jar bootstrapMavenEnforcer10alpha4Jar bootstrapMavenPlugin243Jar bootstrapMavenRemoteResources10Jar bootstrapMavenResources23Jar apacheParent5 mavenCompiler202 mavenParent11 mavenPlugins13 ];
     m2Path = "/org/apache/maven/plugins/maven-install-plugin/2.3";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1e6d61426e6..c657d3695009 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4359,6 +4359,7 @@ let
     mavenClean25 = self.mavenPlugins.mavenCleanGen.mavenClean25;
 
     mavenCompilerGen = callPackage ../development/java-modules/maven-plugins/maven-compiler-plugin { };
+    mavenCompiler202 = self.mavenPlugins.mavenCompilerGen.mavenCompiler202;
     mavenCompiler31 = self.mavenPlugins.mavenCompilerGen.mavenCompiler31;
 
     mavenEnforcerGen = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin { };
