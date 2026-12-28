From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] electron-mail: use finalAttrs for appimage, hardcode pname
Date: Mon, 28 Dec 2026 20:11:20 +0000
Message-ID: <608643.patch.0420a915d0b5@nixpkgs.nixlore.dev>
In-Reply-To: <608643@nixpkgs.nixlore.dev>
References: <608643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608643/commits/0420a915d0b5060a4b1e72ee4cba8f444fee78a4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-mail/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index 24a84710e91b..cd63aa4f16cd 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -24,10 +24,6 @@ let
 
   src = sources.${stdenvNoCC.hostPlatform.system};
 
-  appimageContents = appimageTools.extract {
-    inherit src pname version;
-  };
-
   meta = {
     description = "Unofficial Election-based ProtonMail desktop client";
     mainProgram = "electron-mail";
@@ -44,7 +40,7 @@ let
     changelog = "https://github.com/vladimiry/ElectronMail/releases/tag/v${version}";
   };
 
-  linux = appimageTools.wrapType2 {
+  linux = appimageTools.wrapType2 (finalAttrs: {
     inherit
       src
       pname
@@ -55,17 +51,17 @@ let
     passthru.updateScript = ./update.sh;
 
     extraInstallCommands = ''
-      install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-      substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-      cp -r ${appimageContents}/usr/share/icons $out/share
+      install -m 444 -D ${finalAttrs.contents}/electron-mail.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/electron-mail.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=electron-mail'
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share
     '';
 
     extraPkgs = pkgs: [
       pkgs.libsecret
       pkgs.libappindicator
     ];
-  };
+  });
 
   darwin = stdenvNoCC.mkDerivation {
     inherit
@@ -88,7 +84,7 @@ let
 
       mkdir -p $out/Applications
       cp -r *.app $out/Applications/
-      makeWrapper "$out/Applications/electron-mail.app/Contents/MacOS/electron-mail" $out/bin/${pname}
+      makeWrapper "$out/Applications/electron-mail.app/Contents/MacOS/electron-mail" $out/bin/electron-mail
 
       runHook postInstall
     '';
