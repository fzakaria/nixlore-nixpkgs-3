From: "Shreyas Pals" <71091209+Shreyas-Pals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] minion: fix crash when selecting addon directory
Date: Wed, 08 Jul 2026 11:45:02 +0000
Message-ID: <539572.patch.2a6c58c554cf@nixpkgs.nixlore.dev>
In-Reply-To: <539572@nixpkgs.nixlore.dev>
References: <539572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572/commits/2a6c58c554cf3667acf38476177a59c4800baf2f
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes 'GLib-GIO-ERROR: No GSettings schemas are installed on the
  system' error and subsequent crash.
---
 pkgs/by-name/mi/minion/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minion/package.nix b/pkgs/by-name/mi/minion/package.nix
index 5f433b1bed8f..8a9f02f64bf7 100644
--- a/pkgs/by-name/mi/minion/package.nix
+++ b/pkgs/by-name/mi/minion/package.nix
@@ -16,6 +16,10 @@ let
     inherit openjfx_jdk;
   };
 
+  # Wrapper class to bypass "JavaFX runtime components are missing" error
+  # which occurs when the main entrypoint class directly extends Application.
+  # This fix was mentioned in https://www.reddit.com/r/JavaFX/comments/k7aa9q/javafx_error_error_javafx_runtime_components_are
+
   launcherSrc = builtins.toFile "Launcher.java" ''
     public class Launcher {
         public static void main(String[] args) {
@@ -62,6 +66,14 @@ stdenvNoCC.mkDerivation rec {
     install -D Minion-jfx.jar "$out/share/minion/Minion-jfx.jar"
     cp -r ./lib "$out/share/minion/"
 
+    runHook postInstall
+  '';
+
+  # gappsWrapperArgs is populated during fixupPhase, so makeWrapper must run in preFixup.
+  # Reference: https://ryantm.github.io/nixpkgs/languages-frameworks/gnome/
+  # JFX_NATIVE prevents "Graphics Device initialization failed" errors.
+
+  preFixup = ''
     JFX_MODULES="${openjfx_jdk}/modules/javafx.base:${openjfx_jdk}/modules/javafx.controls:${openjfx_jdk}/modules/javafx.graphics:${openjfx_jdk}/modules/javafx.fxml:${openjfx_jdk}/modules/javafx.web:${openjfx_jdk}/modules/javafx.media:${openjfx_jdk}/modules/javafx.swing"
     JFX_NATIVE="${openjfx_jdk}/modules_libs/javafx.graphics:${openjfx_jdk}/modules_libs/javafx.web:${openjfx_jdk}/modules_libs/javafx.media"
 
@@ -74,8 +86,6 @@ stdenvNoCC.mkDerivation rec {
       --add-flags "--add-exports=javafx.graphics/javafx.scene.image=ALL-UNNAMED" \
       --add-flags "--add-opens=javafx.graphics/javafx.scene.image=ALL-UNNAMED" \
       --add-flags "Launcher"
-
-    runHook postInstall
   '';
 
   desktopItems = [
