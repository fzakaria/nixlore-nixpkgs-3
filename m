From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnviewmp: use finalAttrs
Date: Fri, 20 Nov 2026 21:03:14 +0000
Message-ID: <590995.patch.f416b25688c6@nixpkgs.nixlore.dev>
In-Reply-To: <590995@nixpkgs.nixlore.dev>
References: <590995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590995/commits/f416b25688c64fe1d54ec5a27e7f761834e3e425
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnviewmp/package.nix | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
index a3c5acfd4da3..488592035f1a 100644
--- a/pkgs/by-name/xn/xnviewmp/package.nix
+++ b/pkgs/by-name/xn/xnviewmp/package.nix
@@ -9,7 +9,16 @@
   writeShellScript,
   nix-update,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "xnviewmp";
+  version = "1.12.2";
+
+  src = fetchurl {
+    url = "https://download.xnview.com/old_versions/XnView_MP/XnView_MP-${finalAttrs.version}.glibc2.34-x86_64.AppImage";
+    hash = "sha256-K7S5cdwATPdaiLzQBLgn2kzEmrYRTqAfizpQKg30qCE=";
+  };
+
   icon =
     runCommand "xnviewmp-icon.png"
       {
@@ -22,15 +31,6 @@ let
       ''
         magick $src -resize 512x512 $out
       '';
-in
-appimageTools.wrapType2 rec {
-  pname = "xnviewmp";
-  version = "1.12.2";
-
-  src = fetchurl {
-    url = "https://download.xnview.com/old_versions/XnView_MP/XnView_MP-${version}.glibc2.34-x86_64.AppImage";
-    hash = "sha256-K7S5cdwATPdaiLzQBLgn2kzEmrYRTqAfizpQKg30qCE=";
-  };
 
   nativeBuildInputs = [
     copyDesktopItems
@@ -52,11 +52,11 @@ appimageTools.wrapType2 rec {
   ];
 
   extraInstallCommands = ''
-    install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/xnviewmp.png
+    install -m 444 -D ${finalAttrs.icon} $out/share/icons/hicolor/512x512/apps/xnviewmp.png
   '';
 
   passthru = {
-    inherit src;
+    inherit (finalAttrs) src;
     updateScript = writeShellScript "update-xnviewmp" ''
       latestVersion=$(curl --fail --silent "http://www.xnview.com/update.txt" | awk -F= '/\[XnViewMP\]/{getline; if($1=="version") print $2}')
       ${lib.getExe nix-update} xnviewmp --version $latestVersion
@@ -74,4 +74,4 @@ appimageTools.wrapType2 rec {
     maintainers = with lib.maintainers; [ oddlama ];
     platforms = lib.platforms.linux;
   };
-}
+})
