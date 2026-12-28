From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] handheld-daemon-ui: use finalAttrs for appimage, hardcode pname
Date: Mon, 28 Dec 2026 20:11:21 +0000
Message-ID: <608643.patch.70c8935e6b8d@nixpkgs.nixlore.dev>
In-Reply-To: <608643@nixpkgs.nixlore.dev>
References: <608643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608643/commits/70c8935e6b8d840a865b6f646bbab3d5ed37cb03
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon-ui/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
index 24247f3457f5..803b737251bf 100644
--- a/pkgs/by-name/ha/handheld-daemon-ui/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
@@ -3,7 +3,7 @@
   appimageTools,
   fetchurl,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "handheld-daemon-ui";
   version = "3.4.2";
 
@@ -11,23 +11,19 @@ let
     url = "https://github.com/hhd-dev/hhd-ui/releases/download/v${version}/hhd-ui.Appimage";
     hash = "sha256-91Wa50dJAW6Re1MBperHFoftAPagihUP4fv5cMb+pxI=";
   };
-  extractedFiles = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
 
   extraInstallCommands = ''
     # Handheld-daemon expects the UI binary to be called hhd-ui
-    mv $out/bin/${pname}* $out/bin/hhd-ui
+    mv $out/bin/handheld-daemon-ui* $out/bin/hhd-ui
 
     mkdir -p $out/share/applications
-    substitute ${extractedFiles}/hhd-ui.desktop \
+    substitute ${finalAttrs.contents}/hhd-ui.desktop \
       $out/share/applications/hhd-ui.desktop \
       --replace-fail "Exec=AppRun" "Exec=hhd-ui" \
       --replace-fail "Categories=game;" "Categories=Game;"
     iconDir=$out/share/icons/hicolor/512x512/apps
     mkdir -p $iconDir
-    cp ${extractedFiles}/hhd-ui.png $iconDir
+    cp ${finalAttrs.contents}/hhd-ui.png $iconDir
   '';
 
   meta = {
@@ -39,4 +35,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
