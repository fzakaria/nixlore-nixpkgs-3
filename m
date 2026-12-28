From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hydralauncher: use finalAttrs for appimage, hardcode pname, no Exec=$out/bin
Date: Mon, 28 Dec 2026 20:11:22 +0000
Message-ID: <608643.patch.911041d0300b@nixpkgs.nixlore.dev>
In-Reply-To: <608643@nixpkgs.nixlore.dev>
References: <608643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608643/commits/911041d0300b677e01a59742094caddbff0b0f94
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hydralauncher/package.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/hy/hydralauncher/package.nix b/pkgs/by-name/hy/hydralauncher/package.nix
index 6f1e4d564577..6370bbb87beb 100644
--- a/pkgs/by-name/hy/hydralauncher/package.nix
+++ b/pkgs/by-name/hy/hydralauncher/package.nix
@@ -4,27 +4,22 @@
   appimageTools,
   nix-update-script,
 }:
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "hydralauncher";
   version = "4.4.3";
   src = fetchurl {
-    url = "https://github.com/hydralauncher/hydra/releases/download/v${version}/hydralauncher-${version}.AppImage";
+    url = "https://github.com/hydralauncher/hydra/releases/download/v${finalAttrs.version}/hydralauncher-${finalAttrs.version}.AppImage";
     hash = "sha256-2NxZVH9U6tjem/yPz870q0gY86ccmqa6YemXbUXcPdE=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname src version; };
-in
-appimageTools.wrapType2 {
-  inherit pname src version;
-
   extraInstallCommands = ''
-    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/512x512/apps/hydralauncher.png \
+    install -Dm644 ${finalAttrs.contents}/usr/share/icons/hicolor/512x512/apps/hydralauncher.png \
       $out/share/icons/hicolor/512x512/apps/hydralauncher.png
 
-    install -Dm644 ${appimageContents}/hydralauncher.desktop \
+    install -Dm644 ${finalAttrs.contents}/hydralauncher.desktop \
       $out/share/applications/hydralauncher.desktop
     substituteInPlace $out/share/applications/hydralauncher.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${placeholder "out"}/bin/hydralauncher'
+      --replace-fail 'Exec=AppRun' 'Exec=hydralauncher'
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -32,11 +27,11 @@ appimageTools.wrapType2 {
   meta = {
     description = "Game launcher with its own embedded bittorrent client";
     homepage = "https://github.com/hydralauncher/hydra";
-    changelog = "https://github.com/hydralauncher/hydra/releases/tag/v${version}";
+    changelog = "https://github.com/hydralauncher/hydra/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
     mainProgram = "hydralauncher";
     platforms = lib.platforms.linux;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
-}
+})
