From: "Shreyas Pals" <71091209+Shreyas-Pals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] minion: fix JavaFX modules issue
Date: Wed, 08 Jul 2026 11:45:01 +0000
Message-ID: <539572.patch.3862120ce60c@nixpkgs.nixlore.dev>
In-Reply-To: <539572@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572/commits/3862120ce60c664e0ed3d29e37bf96492012b15d
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mi/minion/package.nix | 42 +++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
index 03f964b27740..5f433b1bed8f 100644
--- a/pkgs/by-name/mi/minion/package.nix
+++ b/pkgs/by-name/mi/minion/package.nix
@@ -16,17 +16,17 @@ let
     inherit openjfx_jdk;
   };
 
-  jvmArgs = [
-    "-cp $out/share/minion/lib"
-    "--add-exports=javafx.graphics/com.sun.javafx.css=ALL-UNNAMED"
-    "--add-exports=javafx.graphics/javafx.scene.image=ALL-UNNAMED"
-    "--add-opens=javafx.graphics/javafx.scene.image=ALL-UNNAMED"
-    "--add-opens=java.base/java.lang=ALL-UNNAMED"
-  ];
+  launcherSrc = builtins.toFile "Launcher.java" ''
+    public class Launcher {
+        public static void main(String[] args) {
+            gg.minion.Minion.main(args);
+        }
+    }
+  '';
 in
 stdenvNoCC.mkDerivation rec {
-  version = "3.0.12";
   pname = "minion";
+  version = "3.0.12";
 
   src = fetchzip {
     url = "https://cdn.mmoui.com/minion/v3/Minion${version}-java.zip";
@@ -41,15 +41,39 @@ stdenvNoCC.mkDerivation rec {
 
   dontWrapGApps = true;
 
+  buildPhase = ''
+    runHook preBuild
+
+    cp ${launcherSrc} Launcher.java
+
+    JFX_MODULES="${openjfx_jdk}/modules/javafx.base:${openjfx_jdk}/modules/javafx.controls:${openjfx_jdk}/modules/javafx.graphics:${openjfx_jdk}/modules/javafx.fxml:${openjfx_jdk}/modules/javafx.web:${openjfx_jdk}/modules/javafx.media:${openjfx_jdk}/modules/javafx.swing"
+
+    ${openjdk}/bin/javac -cp "Minion-jfx.jar:lib/*:$JFX_MODULES" Launcher.java -d .
+
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
+    mkdir -p "$out/share/minion"
+
+    install -D Launcher.class "$out/share/minion/Launcher.class"
     install -D Minion-jfx.jar "$out/share/minion/Minion-jfx.jar"
     cp -r ./lib "$out/share/minion/"
 
+    JFX_MODULES="${openjfx_jdk}/modules/javafx.base:${openjfx_jdk}/modules/javafx.controls:${openjfx_jdk}/modules/javafx.graphics:${openjfx_jdk}/modules/javafx.fxml:${openjfx_jdk}/modules/javafx.web:${openjfx_jdk}/modules/javafx.media:${openjfx_jdk}/modules/javafx.swing"
+    JFX_NATIVE="${openjfx_jdk}/modules_libs/javafx.graphics:${openjfx_jdk}/modules_libs/javafx.web:${openjfx_jdk}/modules_libs/javafx.media"
+
     makeWrapper ${lib.getExe openjdk} $out/bin/minion \
       "''${gappsWrapperArgs[@]}" \
-      --add-flags "${lib.concatStringsSep " " jvmArgs} -jar $out/share/minion/Minion-jfx.jar"
+      --add-flags "-Djava.library.path=$JFX_NATIVE" \
+      --add-flags "-cp $out/share/minion:$out/share/minion/Minion-jfx.jar:$out/share/minion/lib/*:$JFX_MODULES" \
+      --add-flags "--add-opens=java.base/java.lang=ALL-UNNAMED" \
+      --add-flags "--add-exports=javafx.graphics/com.sun.javafx.css=ALL-UNNAMED" \
+      --add-flags "--add-exports=javafx.graphics/javafx.scene.image=ALL-UNNAMED" \
+      --add-flags "--add-opens=javafx.graphics/javafx.scene.image=ALL-UNNAMED" \
+      --add-flags "Launcher"
 
     runHook postInstall
   '';
