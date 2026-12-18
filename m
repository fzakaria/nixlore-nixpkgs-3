From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] dux-files: 2.1.2 -> 2.2.0
Date: Fri, 18 Dec 2026 12:37:04 +0000
Message-ID: <604193.patch.7f0229ae8ba6@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/7f0229ae8ba6188f657bc9bd53e96fdee628c864
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123704.BzoDUgssbGQpvqrTb8ySOXW9pPAzm5SUdnkN5Fb1MNs@z>

---
 pkgs/by-name/du/dux-files/package.nix | 39 ++++++++++++++++-----------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/du/dux-files/package.nix b/pkgs/by-name/du/dux-files/package.nix
index 73974c00c789..baa7d2a7cec4 100644
--- a/pkgs/by-name/du/dux-files/package.nix
+++ b/pkgs/by-name/du/dux-files/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGo127Module,
+  dux-qt-runtime,
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
@@ -9,12 +10,13 @@
   bubblewrap,
   ffmpegthumbnailer,
   poppler-utils,
-  quickshell,
+  qt6,
+  withPdfPreview ? lib.meta.availableOn stdenv.hostPlatform qt6.qtwebengine,
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "dux-files";
-  version = "2.1.2";
+  version = "2.2.0";
 
   __structuredAttrs = true;
 
@@ -23,17 +25,17 @@ buildGo127Module (finalAttrs: {
     repo = "dux-files";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Y1zO6wuqDgP9oUF35F81MruOfCYX1em8veYtV20+5d8=";
+    hash = "sha256-L6FXJPwHPGaQvRmufXK+ubwEkV1GGVzI7UYl/C92hGM=";
   };
 
   modRoot = "core";
-  vendorHash = "sha256-IEWUzEoOaCpWKIRDJd2JaWQl0J+doeIvrunnbofYZqA=";
+  vendorHash = "sha256-ivhVk8/BTbi+47Z+gkTqqVgClNecGBzAwpvMSxinlvM=";
 
   subPackages = [ "cmd/dfiles" ];
   tags = [ "withshell" ];
 
   postPatch = ''
-    make -C core sync-shell
+    make -C core QTRUNTIME=0 sync-shell
   '';
 
   ldflags = [
@@ -73,19 +75,24 @@ buildGo127Module (finalAttrs: {
       $out/lib/systemd/user/dfiles.service \
       --replace-fail /usr/bin/dfiles $out/bin/dfiles
 
-    wrapProgram $out/bin/dfiles \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          quickshell
-          bubblewrap
-          ffmpegthumbnailer
-          poppler-utils
-        ]
-      }
+    ${dux-qt-runtime.wrapDuxApp {
+      program = "dfiles";
+      # QtQuick.Pdf is shipped with Qt WebEngine.
+      extraQtPackages = lib.optional withPdfPreview qt6.qtwebengine;
+      extraArgs = ''
+        --prefix PATH : ${
+          lib.makeBinPath [
+            bubblewrap
+            ffmpegthumbnailer
+            poppler-utils
+          ]
+        }
+      '';
+    }}
 
     # pkexec authorizes the executable behind the wrapper.
     substituteInPlace $out/share/polkit-1/actions/dev.duxlabs.files.policy \
-      --replace-fail /usr/bin/dfiles $out/bin/.dfiles-wrapped
+      --replace-fail /usr/bin/dfiles $out/libexec/dfiles
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd dfiles \
@@ -97,7 +104,7 @@ buildGo127Module (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "File manager for Wayland built with Quickshell and Go";
+    description = "File manager for Wayland built with Qt Quick and Go";
     homepage = "https://github.com/duxlabs-dev/dux-files";
     changelog = "https://github.com/duxlabs-dev/dux-files/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
