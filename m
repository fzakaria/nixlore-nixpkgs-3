From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heynote: use finalAttrs
Date: Tue, 22 Dec 2026 20:46:04 +0000
Message-ID: <606127.patch.d371641d5d81@nixpkgs.nixlore.dev>
In-Reply-To: <606127@nixpkgs.nixlore.dev>
References: <606127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606127/commits/d371641d5d81e8418bc37350ef4ab571d1d47169
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heynote/package.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
index b6fb6ba4cf67..4a85dba040a0 100644
--- a/pkgs/by-name/he/heynote/package.nix
+++ b/pkgs/by-name/he/heynote/package.nix
@@ -5,29 +5,22 @@
   lib,
   nix-update-script,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
   pname = "heynote";
   version = "2.9.1";
 
   src = fetchurl {
-    url = "https://github.com/heyman/heynote/releases/download/v${version}/Heynote_${version}_x86_64.AppImage";
-    sha256 = "sha256-37as29Jh5Xz3nEW5aryD52puqaCiAxlMBs+aRIZbbU8=";
-  };
-
-  appimageContents = appimageTools.extract {
-    inherit version pname src;
+    url = "https://github.com/heyman/heynote/releases/download/v${finalAttrs.version}/Heynote_${finalAttrs.version}_x86_64.AppImage";
+    hash = "sha256-37as29Jh5Xz3nEW5aryD52puqaCiAxlMBs+aRIZbbU8=";
   };
 
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   nativeBuildInputs = [ desktop-file-utils ];
 
   extraInstallCommands = ''
     mkdir -p $out/share/licenses/heynote
-    install -D ${appimageContents}/heynote.png -t $out/share/icons/hicolor/512x512/apps
-    cp ${appimageContents}/heynote.desktop $out
+    install -D ${finalAttrs.contents}/heynote.png -t $out/share/icons/hicolor/512x512/apps
+    cp ${finalAttrs.contents}/heynote.desktop $out
     # verify binary is present
     stat $out/bin/heynote
     desktop-file-install --dir $out/share/applications \
@@ -42,7 +35,7 @@ appimageTools.wrapType2 {
     mainProgram = "heynote";
     description = "Dedicated scratchpad for developers";
     homepage = "https://heynote.com/";
-    changelog = "https://github.com/heyman/heynote/releases/v${version}";
+    changelog = "https://github.com/heyman/heynote/releases/tag/v${finalAttrs.version}";
     license = with lib.licenses; [
       mit
       commons-clause
@@ -50,4 +43,4 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [ jasoncrevier ];
     platforms = lib.platforms.x86_64;
   };
-}
+})
