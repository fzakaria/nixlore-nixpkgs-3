From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tika: 2.9.3 -> 4.3.0
Date: Mon, 21 Dec 2026 04:54:20 +0000
Message-ID: <605342.patch.bd79e7670f16@nixpkgs.nixlore.dev>
In-Reply-To: <605342@nixpkgs.nixlore.dev>
References: <605342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605342/commits/bd79e7670f164ac7a92d53965d0fb4384ff89857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tika/package.nix              | 75 +++++++------------
 ...emove-duplicate-zookeeper-dependency.patch | 23 ------
 2 files changed, 28 insertions(+), 70 deletions(-)
 delete mode 100644 pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch

diff --git a/pkgs/by-name/ti/tika/package.nix b/pkgs/by-name/ti/tika/package.nix
index 0f440244ca74..7aafe68f247b 100644
--- a/pkgs/by-name/ti/tika/package.nix
+++ b/pkgs/by-name/ti/tika/package.nix
@@ -1,13 +1,11 @@
 {
   lib,
-  stdenv,
   maven,
   jdk17,
   jre17_minimal,
   fetchFromGitHub,
-  fetchpatch,
   makeWrapper,
-  mvnDepsHash ? null,
+  unzip,
   enableGui ? true,
   enableOcr ? true,
   runCommand,
@@ -16,16 +14,6 @@
 }:
 
 let
-  mvnDepsHashes = {
-    "x86_64-linux" = "sha256-ZlGOxVXU63AKzfWeOLGPa2l8v+Rv8Bzr4H/Er62cxk8=";
-    "aarch64-linux" = "sha256-CrOYBEnp8cVpdF2PrpGQjmdYH8ZKupm9Jf1LVyNoObk=";
-    "aarch64-darwin" = "sha256-zvvko6wSJoc2cgMLl7XVmypq0vVTirrIpJiEdypPlrU=";
-  };
-
-  knownMvnDepsHash =
-    mvnDepsHashes.${stdenv.system}
-      or (lib.warn "This platform doesn't have a default mvnDepsHash value, you'll need to specify it manually" lib.fakeHash);
-
   jdk = jre17_minimal.override {
     modules = [
       "java.base"
@@ -34,55 +22,48 @@ let
       "java.management"
       "java.naming"
       "java.sql"
+      "jdk.charsets"
     ];
     jdk = jdk17;
   };
 in
 maven.buildMavenPackage rec {
   pname = "tika";
-  version = "2.9.3";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "tika";
     tag = version;
-    hash = "sha256-nuiE+MWJNA4PLprAC0vDBadk34TFsVEDBcCZct1XRxo=";
+    hash = "sha256-CHRRwktbl51Wes8jPFDF4KQLweA6CLwCxbl4kl8hByc=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2025-54988.patch";
-      url = "https://github.com/apache/tika/commit/bfee6d5569fe9197c4ea947a96e212825184ca33.patch";
-      hash = "sha256-LHM2SafZ85f53mWWSbA4ZQ/QSiDeiwNnzAbLGqGQqPM=";
-    })
-    # maven >= 3.10 rejects the duplicate org.apache.zookeeper:zookeeper
-    # dependencyManagement entry in tika-parent as a model validation error
-    ./remove-duplicate-zookeeper-dependency.patch
-  ];
-
   buildOffline = true;
 
   manualMvnArtifacts = [
-    "org.objenesis:objenesis:2.1"
-    "org.apache.apache.resources:apache-jar-resource-bundle:1.5"
-    "org.apache.maven.surefire:surefire-junit-platform:3.1.2"
-    "org.junit.platform:junit-platform-launcher:1.10.0"
+    "com.google.errorprone:error_prone_annotations:2.21.1"
+    "com.google.googlejavaformat:google-java-format:1.28.0"
+    "org.apache.apache.resources:apache-jar-resource-bundle:1.8"
+    "xerces:xercesImpl:2.12.2"
+    "xml-apis:xml-apis:2.0.2"
   ];
 
   mvnJdk = jdk17;
-  mvnHash = if mvnDepsHash != null then mvnDepsHash else knownMvnDepsHash;
-
-  mvnParameters = toString (
-    [
-      "-DskipTests=true" # skip tests (out of memory exceptions)
-      "-Dossindex.skip" # skip dependency with vulnerability (recommended by upstream)
-    ]
-    ++ lib.optionals (!enableGui) [
-      "-am -pl :tika-server-standard"
-    ]
-  );
+  mvnHash = "sha256-JcYoaZ6Yk2vaY/JTCnk8kjIiWKiyvAcSMlDOP77YycA=";
+
+  mvnParameters = toString [
+    "-DskipTests=true" # skip tests (out of memory exceptions)
+    "-Dreadability.skipUpstreamTests=true" # skip downloading optional readability test pages
+    "-Dossindex.skip" # skip dependency with vulnerability (recommended by upstream)
+    "-am"
+    # avoid tika-grpc which requires some extra dependencies and some file generation
+    "-pl :tika-server-standard${lib.optionalString enableGui ",:tika-app"}"
+  ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
 
   installPhase =
     let
@@ -106,18 +87,18 @@ maven.buildMavenPackage rec {
     ''
       runHook preInstall
 
-      # Note: using * instead of version would match multiple files
+      mkdir -p $out/share/tika
     ''
     + lib.optionalString enableGui ''
-      install -Dm644 tika-app/target/tika-app-${version}.jar $out/share/tika/tika-app.jar
+      unzip -q tika-app/target/tika-app-${version}.zip -d $out/share/tika/app
       makeWrapper ${jdk}/bin/java $out/bin/tika-app \
-          --add-flags "${flags} -jar $out/share/tika/tika-app.jar"
+          --add-flags "${flags} -jar $out/share/tika/app/tika-app-${version}.jar"
     ''
     + ''
-      install -Dm644 tika-server/tika-server-standard/target/tika-server-standard-${version}.jar $out/share/tika/tika-server.jar
+      unzip -q tika-server/tika-server-standard/target/tika-server-standard-${version}.zip -d $out/share/tika/server
       makeWrapper ${jdk}/bin/java $out/bin/tika-server \
           --prefix PATH : ${binPath} \
-          --add-flags "-jar $out/share/tika/tika-server.jar"
+          --add-flags "-jar $out/share/tika/server/tika-server-standard-${version}.jar"
 
       runHook postInstall
     '';
diff --git a/pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch b/pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch
deleted file mode 100644
index 2c5273a5267e..000000000000
--- a/pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-Remove the first of two identical zookeeper dependencyManagement entries.
-
-The tika-parent pom declares org.apache.zookeeper:zookeeper twice in
-dependencyManagement (once in the general section, once for the Solr 8
-emitter), both resolving to ${zookeeper.version}. Maven >= 3.10 rejects
-duplicate dependencies as a model validation error. Removing the first
-declaration keeps the commented one and does not change resolution, as
-both pick the same version.
----
---- a/tika-parent/pom.xml
-+++ b/tika-parent/pom.xml
-@@ -496,11 +496,6 @@
-         <version>6.4.1</version>
-       </dependency>
-       <dependency>
--        <groupId>org.apache.zookeeper</groupId>
--        <artifactId>zookeeper</artifactId>
--        <version>${zookeeper.version}</version>
--      </dependency>
--      <dependency>
-         <groupId>com.amazonaws</groupId>
-         <artifactId>aws-java-sdk-s3</artifactId>
-         <version>${aws.version}</version>
