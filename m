From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix versionedDerivation by providing mergeAttrsByFuncDefaultsClean
Date: Tue, 14 May 2013 22:43:23 +0000
Message-ID: <532.patch.ae99141f4a86@nixpkgs.nixlore.dev>
In-Reply-To: <532@nixpkgs.nixlore.dev>
References: <532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532/commits/ae99141f4a8613817b5e3d8b677f2e7742d704fb
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding multiple versions of sbt. Probably you want to use the latest.
---
 .../simple-build-tool/default.nix             | 108 +++++++++++++-----
 pkgs/lib/misc.nix                             |   2 +
 2 files changed, 82 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/tools/build-managers/simple-build-tool/default.nix b/pkgs/development/tools/build-managers/simple-build-tool/default.nix
index 218957ae360d..233487e55657 100644
--- a/pkgs/development/tools/build-managers/simple-build-tool/default.nix
+++ b/pkgs/development/tools/build-managers/simple-build-tool/default.nix
@@ -1,41 +1,93 @@
-{ stdenv, fetchurl }:
-
-# Depends on a JRE at runtime.
+{ stdenv, versionedDerivation, fetchurl, version ? "xsbt-0.12.3" }:
 
 let
-  version = "0.7.3";
+
+      description = "A build tool for Scala";
+      longDescription = name: ''
+        ${name} is a simple build tool for Scala projects that aims to do the
+        basics well.
+
+        This package is the sbt launcher which automatically manages
+        and downloads dependencies, including the SBT package and the
+        Scala compiler.
+      '';
+
+      metaSBT = {
+        inherit description;
+        longDescription = longDescription "sbt";
+        homepage = http://code.google.com/p/simple-build-tool/;
+        license = "bsd";
+      };
+
+      metaXSBT = {
+        inherit description;
+        longDescription = longDescription "xsbt";
+        homepage = https://github.com/harrah/xsbt;
+        license = "bsd";
+      };
+
 in
-  stdenv.mkDerivation rec {
+
+# Depends on a JRE at runtime.
+
+versionedDerivation "simple-build-tool" version {
+  "0.7.3"= let version = "0.7.3"; in {
     name = "simple-build-tool-${version}";
     src = fetchurl {
       url = "http://simple-build-tool.googlecode.com/files/sbt-launch-${version}.jar";
       sha256 = "1nciifzf00cs54a4h57a7v1hyklm5vgln0sscmz5kzv96ggphs6k";
     };
+    meta = metaSBT;
+  };
 
-    installPhase = ''
-      mkdir -pv "$out/lib/java"
-      cp $src "$out/lib/java/sbt-launch-${version}.jar"
-      mkdir -p "$out/bin"
-      cat > "$out/bin/sbt" <<EOF
-      #! /bin/sh
-      exec java -jar $out/lib/java/sbt-launch-${version}.jar "\$@"
-      EOF
-      chmod u+x "$out/bin/sbt"
-    '';
+  "0.7.7"= let version = "0.7.7"; in {
+    name = "simple-build-tool-${version}";
+    src = fetchurl {
+      url = "http://simple-build-tool.googlecode.com/files/sbt-launch-${version}.jar";
+      # sha256 = "1nciifzf00cs54a4h57a7v1hyklm5vgln0sscmz5kzv96ggphs6j";
+      sha256 = "2720b033012a7509f7fbdfddfa69c07b105452a6f95bc410cb7dc34c1594ab3d";
+    };
+    meta = metaSBT;
+  };
 
-    phases = "installPhase";
+  "xsbt-0.11.2" = { # scala 2.9
+    name = "xsbt";
 
-    meta = {
-      description = "A build tool for Scala";
-      longDescription = ''
-        sbt is a simple build tool for Scala projects that aims to do the
-        basics well.
+    # scala needs much more PermGen space
+    javaArgs = "-Xmx1024M";
+    # from https://github.com/harrah/xsbt/wiki/Getting-Started-Setup
+    src = fetchurl {
+      url = http://typesafe.artifactoryonline.com/typesafe/ivy-releases/org.scala-tools.sbt/sbt-launch/0.11.2/sbt-launch.jar;
+      sha256 = "14fbzvb1s66wpbqznw65a7nn27qrq1i9pd7wlbydv8ffl49d262n";
+    };
+    meta = metaXSBT;
+  };
 
-	This package is the sbt launcher which automatically manages
-	and downloads dependencies, including the SBT package and the
-	Scala compiler.
-      '';
-      homepage = http://code.google.com/p/simple-build-tool/;
-      license = "bsd";
+  "xsbt-0.12.3" = {
+    name = "xsbt";
+
+    # scala needs much more PermGen space
+    javaArgs = "-Xmx1024M";
+    # from https://github.com/harrah/xsbt/wiki/Getting-Started-Setup
+    src = fetchurl {
+      url = http://repo.typesafe.com/typesafe/ivy-releases/org.scala-sbt/sbt-launch//0.12.3/sbt-launch.jar;
+      sha256 = "11r26abjzmnmpn65ndbq60qg31s3ichkvzpmxyrq941s1n1dbxgh";
     };
-  }
+    meta = metaXSBT;
+  };
+}
+{
+
+  installPhase = ''
+    mkdir -pv "$out/lib/java"
+    cp $src "$out/lib/java/sbt-launch-${version}.jar"
+    mkdir -p "$out/bin"
+    cat > "$out/bin/sbt" <<EOF
+    #! /bin/sh
+    exec java $javaArgs -jar $out/lib/java/sbt-launch-${version}.jar "\$@"
+    EOF
+    chmod u+x "$out/bin/sbt"
+  '';
+
+  phases = "installPhase";
+}
diff --git a/pkgs/lib/misc.nix b/pkgs/lib/misc.nix
index 0f4c0d0de953..4d887ca2c7cd 100644
--- a/pkgs/lib/misc.nix
+++ b/pkgs/lib/misc.nix
@@ -315,6 +315,8 @@ rec {
       )
     ];
   mergeAttrsByFuncDefaults = foldl mergeAttrByFunc { inherit mergeAttrBy; };
+  mergeAttrsByFuncDefaultsClean = list: removeAttrs (mergeAttrsByFuncDefaults list) ["mergeAttrBy"];
+
   # merge attrs based on version key into mkDerivation args, see mergeAttrBy to learn about smart merge defaults
   #
   # This function is best explained by an example:
