From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] Bootstrap enforcer
Date: Tue, 02 Feb 2016 15:15:53 +0000
Message-ID: <12770.patch.ec13ebf84061@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/ec13ebf840618143433d75dd6de822ce9f9da459
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../maven-enforcer-plugin/bootstrap.nix       | 25 +++++++++++++++++++
 .../maven-install-plugin/default.nix          |  2 +-
 .../maven-site-plugin/default.nix             |  2 +-
 pkgs/development/java-modules/poms.nix        | 11 ++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 5 files changed, 42 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix

diff --git a/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
new file mode 100644
index 000000000000..4551d7a3ddef
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix
@@ -0,0 +1,25 @@
+{ fetchmaven, fetchurl }:
+
+rec {
+  mavenEnforcer10Jar = fetchmaven {
+    version = "1.0";
+    name = "maven-enforcer-plugin-jar";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-enforcer-plugin/1.0/maven-enforcer-plugin-1.0.jar";
+      sha256 = "0q5ys22z5s6k9fnvwhjas8g7y8szrxz3ap9fkswv9pslq7nrrwsn";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0";
+    m2File = "maven-enforcer-plugin-1.0.jar";
+  };
+
+  mavenEnforcer10Pom = fetchmaven {
+    version = "1.0";
+    name = "maven-enforcer-plugin-pom";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/plugins/maven-enforcer-plugin/1.0/maven-enforcer-plugin-1.0.pom";
+      sha256 = "0i84r6cyskr6p5spk1fgkx2dm9fm4ss6ykgkzl4ly89kcrwdfzgg";
+    };
+    m2Path = "/org/apache/maven/plugins/maven-enforcer-plugin/1.0";
+    m2File = "maven-enforcer-plugin-1.0.pom";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
index 27f31c02bdaa..abad48594eae 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-install-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "0xi565jf7jv9iymna0ps8rqgswfb4fx3fmf9smwd0ynl0c8050q2";
     };
-    mavenDeps = [ apacheParent6 apacheParent9 mavenEnforcer10 mavenParent13 mavenParent16 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
+    mavenDeps = [ apacheParent6 apacheParent9 mavenEnforcer10Pom mavenEnforcer10 mavenParent13 mavenParent16 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
     m2Path = "/org/apache/maven/plugins/maven-install-plugin/2.3.1";
   };
 }
diff --git a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
index 1cf0277f1393..b72c5f8ac9cb 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-site-plugin/default.nix
@@ -24,7 +24,7 @@ rec {
       rev = 1724719;
       sha256 = "0q4sm09vgvavf2ylhdsw9bn9ihmi5l1wv0hz9n8riiar5g0w960a";
     };
-    mavenDeps = [ apacheParent6 apacheParent9 mavenParent13 mavenParent16 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
+    mavenDeps = [ apacheParent6 apacheParent7 apacheParent9 mavenEnforcer10Jar mavenEnforcer10Pom mavenEnforcerParent10Pom mavenParent13 mavenParent16 mavenParent17 mavenPlugins14 mavenPlugins18 mavenRemoteResources11Pom mavenRemoteResources11Jar ];
     m2Path = "/org/apache/maven/plugins/maven-site-plugin/3.0-beta-3";
   };
 }
diff --git a/pkgs/development/java-modules/poms.nix b/pkgs/development/java-modules/poms.nix
index daf3c4edb980..8ef445ebbbb8 100644
--- a/pkgs/development/java-modules/poms.nix
+++ b/pkgs/development/java-modules/poms.nix
@@ -79,6 +79,17 @@ rec {
     m2File = "apache-10.pom";
   };
 
+  mavenEnforcerParent10Pom = fetchmaven {
+    version = "1.0";
+    name = "maven-enforcer";
+    src = fetchurl rec {
+      url = "https://svn.apache.org/repos/asf/maven/enforcer/tags/enforcer-1.0/pom.xml";
+      sha256 = "033w1wlj1d16r6vylcsvqch74iw4lz6iqlvmh0hm6j3cqn2cbfli";
+    };
+    m2Path = "org/apache/maven/enforcer/enforcer/1.0";
+    m2File = "enforcer-1.0.pom";
+  };
+
   mavenParent4 = fetchmaven {
     version = 4;
     name = "maven-parent";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bc198102e4d..5a49f2765e82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4306,6 +4306,10 @@ let
     mavenEnforcer10 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer10;
     mavenEnforcer101 = self.mavenPlugins.mavenEnforcerGen.mavenEnforcer101;
 
+    mavenEnforcerBootstrap = callPackage ../development/java-modules/maven-plugins/maven-enforcer-plugin/bootstrap.nix { };
+    mavenEnforcer10Jar = self.mavenPlugins.mavenEnforcerBootstrap.mavenEnforcer10Jar;
+    mavenEnforcer10Pom = self.mavenPlugins.mavenEnforcerBootstrap.mavenEnforcer10Pom;
+
     mavenInstallGen = callPackage ../development/java-modules/maven-plugins/maven-install-plugin { };
     mavenInstall231 = self.mavenPlugins.mavenInstallGen.mavenInstall231;
 
