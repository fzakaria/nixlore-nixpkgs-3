From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] Add maven components
Date: Tue, 02 Feb 2016 15:16:11 +0000
Message-ID: <12770.patch.a530e6c47f7c@nixpkgs.nixlore.dev>
In-Reply-To: <12770@nixpkgs.nixlore.dev>
References: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770/commits/a530e6c47f7c55e6c95840c65a36539e9a8bf6d5
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../java-modules/maven-archiver.nix           | 30 +++++++++++++++++++
 .../java-modules/maven-artifact.nix           | 30 +++++++++++++++++++
 pkgs/development/java-modules/maven-model.nix | 30 +++++++++++++++++++
 .../java-modules/maven-plugin-api.nix         | 30 +++++++++++++++++++
 .../maven-jar-plugin/default.nix              |  3 +-
 .../java-modules/maven-project.nix            | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 15 ++++++++++
 7 files changed, 167 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/java-modules/maven-archiver.nix
 create mode 100644 pkgs/development/java-modules/maven-artifact.nix
 create mode 100644 pkgs/development/java-modules/maven-model.nix
 create mode 100644 pkgs/development/java-modules/maven-plugin-api.nix
 create mode 100644 pkgs/development/java-modules/maven-project.nix

diff --git a/pkgs/development/java-modules/maven-archiver.nix b/pkgs/development/java-modules/maven-archiver.nix
new file mode 100644
index 000000000000..350c02a54467
--- /dev/null
+++ b/pkgs/development/java-modules/maven-archiver.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenArchiverGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/shared/maven-archiver/;
+      description = "The Maven Archiver is mainly used by plugins to handle packaging.";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenArchiver241 = mavenArchiverGen {
+    name = "maven-archiver-2.4.1";
+    src = fetchsvn {
+      url = "https://svn.apache.org/repos/asf/maven/shared/tags/maven-archiver-2.4.1/";
+      rev = 1724719;
+      sha256 = "1irxgz6amxq1f5q6w7lq77ay6yc0g1lr9ys8vy7xhaaxrj3c7875";
+    };
+    mavenDeps = [  ];
+    m2Path = "/org/apache/maven/maven-archiver/2.4.1";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-artifact.nix b/pkgs/development/java-modules/maven-artifact.nix
new file mode 100644
index 000000000000..8fbcd60e6902
--- /dev/null
+++ b/pkgs/development/java-modules/maven-artifact.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenArtifactGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/ref/3.3.9/maven-artifact/;
+      description = "Maven Artifact classes, providing Artifact interface";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenArtifact206 = fetchmaven { # Cannot find source for < 2.2.0
+    version = "2.0.6";
+    name = "maven-artifact-2.0.6";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/maven-artifact/2.0.6/maven-artifact-2.0.6.jar";
+      sha256 = "1diqybzi8sif37pbc99896xpdfff58m1cbjl3cffrpzh1akjjmpl";
+    };
+    m2Path = "/org/apache/maven/maven-artifact/2.0.6";
+    m2File = "maven-artifact-2.0.6.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-model.nix b/pkgs/development/java-modules/maven-model.nix
new file mode 100644
index 000000000000..aba4df1bfc50
--- /dev/null
+++ b/pkgs/development/java-modules/maven-model.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenModelGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = https://maven.apache.org/ref/3.3.9/maven-model/;
+      description = "This is strictly the model for Maven POM (Project Object Model), so really just plain objects";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenModel206 = fetchmaven { # Cannot find source for < 2.2.0
+    version = "2.0.6";
+    name = "maven-model-2.0.6";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/maven-model/2.0.6/maven-model-2.0.6.jar";
+      sha256 = "0qk99jkbi1pzjc7kzr3gsz3k0yfq80m7xbh1ffqrz89dhlhbyvdq";
+    };
+    m2Path = "/org/apache/maven/maven-model/2.0.6";
+    m2File = "maven-model-2.0.6.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugin-api.nix b/pkgs/development/java-modules/maven-plugin-api.nix
new file mode 100644
index 000000000000..b1ac2792118e
--- /dev/null
+++ b/pkgs/development/java-modules/maven-plugin-api.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenPluginApiGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = http://maven.apache.org/ref/3.3.9/maven-plugin-api/source-repository.html;
+      description = "The API for plugins - composed of goals implemented by Mojos - development";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenPluginApi206 = fetchmaven { # Cannot find source for < 2.2.0
+    version = "2.0.6";
+    name = "maven-plugin-api-2.0.6";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/maven-plugin-api/2.0.6/maven-plugin-api-2.0.6.jar";
+      sha256 = "0lsh5qp2psd8xfx3wz342k8frh5hndb32mn5g4qwsp6j72z4pdd1";
+    };
+    m2Path = "/org/apache/maven/maven-plugin-api/2.0.6";
+    m2File = "maven-plugin-api-2.0.6.jar";
+  };
+}
diff --git a/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
index dddb6160b2b3..71636b7cb2be 100644
--- a/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
+++ b/pkgs/development/java-modules/maven-plugins/maven-jar-plugin/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
 
 with pkgs.mavenPlugins;
+with pkgs.javaPackages;
 with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
 
 rec {
@@ -24,7 +25,7 @@ rec {
       rev = 1724719;
       sha256 = "1zm4sh9j0ghnng8lyc7qmhi0p7jf6ns8zvmrdfmq9r5s91xgbbgz";
     };
-    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenEnforcer10Jar bootstrapMavenInstall231Jar bootstrapMavenJar231Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar bootstrapMavenSurefire272Jar apacheParent9 mavenParent16 mavenPlugins18 ];
+    mavenDeps = [ bootstrapMavenClean241Jar bootstrapMavenCompiler232Jar bootstrapMavenEnforcer10Jar bootstrapMavenInstall231Jar bootstrapMavenJar231Jar bootstrapMavenPlugin26Jar bootstrapMavenRemoteResources11Jar bootstrapMavenResources243Jar bootstrapMavenSurefire272Jar apacheParent9 mavenArchiver241 mavenArtifact206 mavenModel206 mavenParent16 mavenPluginApi206 mavenProject206 mavenPlugins18 ];
     m2Path = "/org/apache/maven/plugins/maven-jar-plugin/2.3.1";
   };
 
diff --git a/pkgs/development/java-modules/maven-project.nix b/pkgs/development/java-modules/maven-project.nix
new file mode 100644
index 000000000000..bbae54a22774
--- /dev/null
+++ b/pkgs/development/java-modules/maven-project.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchsvn, mavenbuild, fetchurl, fetchmaven, pkgs }:
+
+with pkgs.mavenPlugins;
+with import ../../poms.nix { inherit fetchurl; inherit fetchmaven; };
+
+rec {
+  mavenProjectGen = { name, src, mavenDeps, m2Path }: mavenbuild rec {
+    inherit name src mavenDeps m2Path;
+
+    meta = {
+      homepage = http://maven.apache.org/;
+      description = "This library is used to not only read Maven project object model files, but to assemble inheritence and to retrieve remote models as required";
+      license = stdenv.lib.licenses.asl20;
+      platforms = stdenv.lib.platforms.all;
+      maintainers = with stdenv.lib.maintainers;
+        [ nequissimus ];
+    };
+  };
+
+  mavenProject206 = fetchmaven { # Cannot find source for < 2.2.0
+    version = "2.0.6";
+    name = "maven-project-2.0.6";
+    src = fetchurl rec {
+      url = "https://repo1.maven.org/maven2/org/apache/maven/maven-project/2.0.6/maven-project-2.0.6.jar";
+      sha256 = "1581dq92q7pmij7kwi01q52bzqb7ql0g4g74qsj4fyakhxayz4gh";
+    };
+    m2Path = "/org/apache/maven/maven-project/2.0.6";
+    m2File = "maven-project-2.0.6.jar";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16240bb8e0d9..05e9e2ffa89e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4312,6 +4312,21 @@ let
 
   javaPackages = {
     commonsIo = callPackage ../development/java-modules/commons-io.nix {};
+
+    mavenArchiver = callPackage ../development/java-modules/maven-archiver.nix {};
+    mavenArchiver241 = self.javaPackages.mavenArchiver.mavenArchiver241;
+
+    mavenArtifact = callPackage ../development/java-modules/maven-artifact.nix {};
+    mavenArtifact206 = self.javaPackages.mavenArtifact.mavenArtifact206;
+
+    mavenModel = callPackage ../development/java-modules/maven-model.nix {};
+    mavenModel206 = self.javaPackages.mavenModel.mavenModel206;
+
+    mavenPluginApi = callPackage ../development/java-modules/maven-plugin-api.nix {};
+    mavenPluginApi206 = self.javaPackages.mavenPluginApi.mavenPluginApi206;
+
+    mavenProject = callPackage ../development/java-modules/maven-project.nix {};
+    mavenProject206 = self.javaPackages.mavenProject.mavenProject206;
   };
 
   mavenPlugins = {
