From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] dux-shell: 2.1.2 -> 2.2.0
Date: Fri, 18 Dec 2026 12:36:58 +0000
Message-ID: <604193.patch.30d23205f8cb@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/30d23205f8cb93b2df8da6de14cc33ac4f9400f7
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123658.sdZG0YwNlW08QxAyFXcCZ8E_XpJcZRP1gbB3R1ADjDA@z>

---
 pkgs/by-name/du/dux-shell/package.nix | 31 +++++++++++++--------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
index 16fe8047eafd..ab8165125c4c 100644
--- a/pkgs/by-name/du/dux-shell/package.nix
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGo127Module,
+  dux-qt-runtime,
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
@@ -10,7 +11,6 @@
   kdePackages,
   pam,
   pam_u2f,
-  qt6,
 }:
 
 buildGo127Module (
@@ -23,13 +23,10 @@ buildGo127Module (
       qtimageformats
       kimageformats
     ];
-
-    qmlImportPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtQmlPrefix}") qmlPkgs);
-    qtPluginPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtPluginPrefix}") qmlPkgs);
   in
   {
     pname = "dux-shell";
-    version = "2.1.2";
+    version = "2.2.0";
 
     __structuredAttrs = true;
 
@@ -38,12 +35,12 @@ buildGo127Module (
       repo = "dux-shell";
       tag = "v${finalAttrs.version}";
       fetchSubmodules = true;
-      hash = "sha256-/YVTvaV+cy80+l0RqWDsnF2nhVdLDmNmcYeXESJ6HZo=";
+      hash = "sha256-BsjBcfCaOA/ZwMw+vqGbyQ5ejFAu2UbThTT0bn5bfw0=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
 
-    vendorHash = "sha256-VP9hmrJwlnjISkLGPjn5Qd7DTbnZrv0KqlgclzXE1Bw=";
+    vendorHash = "sha256-WM2wo9z7JiOncoXfR3oixndoRwc1Iu6DrjrIx1iymBY=";
 
     tags = [ "withshell" ];
 
@@ -76,7 +73,7 @@ buildGo127Module (
       substituteInPlace ../quickshell/assets/pam/other \
         --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so
 
-      make sync-shell
+      make QTRUNTIME=0 sync-shell
     '';
 
     postInstall = ''
@@ -88,14 +85,16 @@ buildGo127Module (
         $out/share/applications/dev.duxlabs.shell.notepad.desktop
       install -D ${finalAttrs.src}/assets/dev.duxlabs.shell.svg \
         $out/share/icons/hicolor/scalable/apps/dev.duxlabs.shell.svg
-      install -D ${finalAttrs.src}/core/assets/danklogo.svg \
-        $out/share/icons/hicolor/scalable/apps/danklogo.svg
 
-      wrapProgram $out/bin/dms \
-        --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
-        --run 'export DMS_ORIG_QT_PLUGIN_PATH="''${QT_PLUGIN_PATH:-}"' \
-        --prefix "NIXPKGS_QT6_QML_IMPORT_PATH" ":" "${qmlImportPath}" \
-        --prefix "QT_PLUGIN_PATH" ":" "${qtPluginPath}"
+      # Restore the original Qt paths when DMS launches other applications.
+      ${dux-qt-runtime.wrapDuxApp {
+        program = "dms";
+        extraQtPackages = qmlPkgs;
+        extraArgs = ''
+          --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
+          --run 'export DMS_ORIG_QT_PLUGIN_PATH="''${QT_PLUGIN_PATH:-}"'
+        '';
+      }}
 
       install -Dm644 ${finalAttrs.src}/assets/systemd/dms.service \
         $out/lib/systemd/user/dms.service
@@ -115,7 +114,7 @@ buildGo127Module (
     };
 
     meta = {
-      description = "Desktop shell for Wayland compositors built with Quickshell and Go";
+      description = "Desktop shell for Wayland compositors built with Qt Quick and Go";
       homepage = "https://duxlabs.dev";
       changelog = "https://github.com/duxlabs-dev/dux-shell/releases/tag/v${finalAttrs.version}";
       license = lib.licenses.mit;
