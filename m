From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] bootstrap maven-jar and maven-install
Date: Tue, 02 Feb 2016 15:16:10 +0000
Message-ID: <12770.patch.34d8acefcafa@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/34d8acefcafad62033be3d971d8843e4743929b5
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-install-plugin/bootstrap.nix             | 14 ++++++++++++++
 .../maven-plugins/maven-jar-plugin/bootstrap.nix   | 14 ++++++++++++++
 .../maven-plugins/maven-jar-plugin/default.nix     |  2 +-
 pkgs/top-level/all-packages.nix                    |  6 ++++++
 4 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-install-plugin/bootstrap.nix
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-jar-plugin/bootstrap.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/bootstrap.nix
new file mode 100644
index 000000000000..fb94496dbf9f
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/bootstrap.nix
@@ -0,0 +1,14 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenInstall231Jar = fetchmaven {
+    version = "2.3.1";
+    name = "bootstrap-maven-install-plugin-jar-2.3.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-install-plugin/2.3.1/maven-install-plugin-2.3.1.jar";
+      sha256 = "0q7zh6ncmh7s8f34b82nlxpsv7z2nag009nks825b7i1x584a5c2";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-install-plugin/2.3.1";
+    m2File = "maven-install-plugin-2.3.1.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/bootstrap.nix
new file mode 100644
index 000000000000..c358d3fb16a9
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/bootstrap.nix
@@ -0,0 +1,14 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenJar231Jar = fetchmaven {
+    version = "2.3.1";
+    name = "bootstrap-maven-jar-plugin-jar-2.3.1";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-jar-plugin/2.3.1/maven-jar-plugin-2.3.1.jar";
+      sha256 = "1484gqpkdkk61h1mcs1kypf9fdsic8nq6c38gqgy1l4q7r977ijj";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-jar-plugin/2.3.1";
+    m2File = "maven-jar-plugin-2.3.1.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
index eca309689bd1..dddb6160b2b3 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "1zm4sh9j0ghnng8lyc7qmhi0p7jf6ns8zvmrdfmq9r5s91xgbbgz";
     };
-    mavenDeps = [  ];
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenEnforcer10Jar bootstrapMavenInstall231Jar bootstrapMavenJar231Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar bootstrapMavenSurefire272Jar apacheParent9 mavenParent16 mavenPlugins18 ];
     m2Path = "/org/apache/maven/plugins/maven-jar-plugin/2.3.1";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fbc661e79ea..16240bb8e0d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4334,6 +4334,12 @@ let
     bootstrapMavenEnforcer10Pom = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer10Pom;
     bootstrapMavenEnforcer101Jar = self.mavenPlugins.bootstrapMavenEnforcer.mavenEnforcer101Jar;
 
+    bootstrapMavenInstall = callPackage ../development/java-modules/maven-plugins/maven-install-plugin/bootstrap.nix { };
+    bootstrapMavenInstall231Jar = self.mavenPlugins.bootstrapMavenInstall.mavenInstall231Jar;
+
+    bootstrapMavenJar = callPackage ../development/java-modules/maven-plugins/maven-jar-plugin/bootstrap.nix { };
+    bootstrapMavenJar231Jar = self.mavenPlugins.bootstrapMavenJar.mavenJar231Jar;
+
     bootstrapMavenPlugin = callPackage ../development/java-modules/maven-plugins/maven-plugin-plugin/bootstrap.nix { };
     bootstrapMavenPlugin243Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin243Jar;
     bootstrapMavenPlugin251Jar = self.mavenPlugins.bootstrapMavenPlugin.mavenPlugin251Jar;
