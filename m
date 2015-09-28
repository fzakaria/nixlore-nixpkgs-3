From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclipses.plugins: shell functions for JAR install
Date: Mon, 28 Sep 2015 23:01:52 +0000
Message-ID: <10125.patch.40eae632ea33@nixpkgs.nixlore.dev>
In-Reply-To: <10125@nixpkgs.nixlore.dev>
References: <10125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10125/commits/40eae632ea3377a9eeb959481ad867c840520aae
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a string variable with two convenience functions called
`installFeatureJar` and `installPluginJar`, respectively. These
functions reduce the need of code duplication and makes
`buildEclipsePlugin` correctly install plugin JAR that require
unpacking.
---
 pkgs/applications/editors/eclipse/plugins.nix | 73 +++++++++++++------
 1 file changed, 49 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index b80d63f69d34..ab926c2549a1 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -1,5 +1,44 @@
 { stdenv, fetchurl, fetchzip, unzip }:
 
+let
+
+  # A few shell functions and variables that are useful for installing
+  # Eclipse feature and plugin JARs.
+  installHelpers = ''
+    dropinDir="$out/eclipse/dropins/$name"
+
+    # Helper function that installs a feature JAR file.
+    installFeatureJar() {
+        local featureJar=$1
+        local featureName=$2
+
+        mkdir -p $dropinDir/features/$featureName
+        unzip $featureJar -d $dropinDir/features/$featureName
+    }
+
+    # Helper function that installs a plugin JAR file.
+    installPluginJar() {
+        local pluginJar=$1
+        local pluginName=$2
+
+        # A bundle should be unpacked if the manifest matches this
+        # pattern.
+        local unpackPat="Eclipse-BundleShape:\\s*dir"
+
+        manifest=$(unzip -p $pluginJar META-INF/MANIFEST.MF)
+
+        if [[ $manifest =~ $unpackPat ]] ; then
+            mkdir $dropinDir/plugins/$pluginName
+            unzip $pluginJar -d $dropinDir/plugins/$pluginName
+        else
+            mkdir -p $dropinDir/plugins
+            cp -v $pluginJar $dropinDir/plugins/$pluginName.jar
+        fi
+    }
+  '';
+
+in
+
 rec {
 
   # A primitive builder of Eclipse plugins. This function is intended
@@ -27,13 +66,15 @@ rec {
       phases = [ "installPhase" ];
 
       installPhase = ''
-        dropinDir="$out/eclipse/dropins/${name}"
+        ${installHelpers}
 
-        mkdir -p $dropinDir/features
-        unzip ${srcFeature} -d $dropinDir/features/
+        featureName=''${srcFeature%.jar}
+        featureName=''${featureName#*-}
+        installFeatureJar $srcFeature $featureName
 
-        mkdir -p $dropinDir/plugins
-        cp -v ${srcPlugin} $dropinDir/plugins/${name}.jar
+        pluginName=''${srcPlugin%.jar}
+        pluginName=''${pluginName#*-}
+        installPluginJar $srcPlugin $pluginName
       '';
 
     });
@@ -47,35 +88,19 @@ rec {
       phases = [ "unpackPhase" "installPhase" ];
 
       installPhase = ''
-        dropinDir="$out/eclipse/dropins/${name}"
+        ${installHelpers}
 
-        # Install features.
         cd features
         for feature in *.jar; do
           featureName=''${feature%.jar}
-          mkdir -p $dropinDir/features/$featureName
-          unzip $feature -d $dropinDir/features/$featureName
+          installFeatureJar $feature $featureName
         done
         cd ..
 
-        # Install plugins.
-        mkdir -p $dropinDir/plugins
-
-        # A bundle should be unpacked if the manifest matches this
-        # pattern.
-        unpackPat="Eclipse-BundleShape:\\s*dir"
-
         cd plugins
         for plugin in *.jar ; do
           pluginName=''${plugin%.jar}
-          manifest=$(unzip -p $plugin META-INF/MANIFEST.MF)
-
-          if [[ $manifest =~ $unpackPat ]] ; then
-            mkdir $dropinDir/plugins/$pluginName
-            unzip $plugin -d $dropinDir/plugins/$pluginName
-          else
-            cp -v $plugin $dropinDir/plugins/
-          fi
+          installPluginJar $plugin $pluginName
         done
         cd ..
       '';
