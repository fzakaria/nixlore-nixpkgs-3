From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vial: use finalAttrs
Date: Tue, 22 Dec 2026 20:20:55 +0000
Message-ID: <606116.patch.655a3122b84a@nixpkgs.nixlore.dev>
In-Reply-To: <606116@nixpkgs.nixlore.dev>
References: <606116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606116/commits/655a3122b84a084f34498c7951f12f9621da1e41
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vial/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vi/vial/package.nix b/pkgs/by-name/vi/vial/package.nix
index b8e4658eef93..a6eff3d9f480 100644
--- a/pkgs/by-name/vi/vial/package.nix
+++ b/pkgs/by-name/vi/vial/package.nix
@@ -3,23 +3,19 @@
   fetchurl,
   appimageTools,
 }:
-let
-  version = "0.7.5";
+
+appimageTools.wrapType2 (finalAttrs: {
   pname = "Vial";
+  version = "0.7.5";
 
   src = fetchurl {
-    url = "https://github.com/vial-kb/vial-gui/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
+    url = "https://github.com/vial-kb/vial-gui/releases/download/v${finalAttrs.version}/Vial-v${finalAttrs.version}-x86_64.AppImage";
     hash = "sha256-sN8i/MOPhaLZ4iJNKz/MdpRIGTZVV/G5qD7o+ID8dAM=";
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
   extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    cp -r ${appimageContents}/usr/share/icons $out/share
+    install -m 444 -D ${finalAttrs.contents}/Vial.desktop -t $out/share/applications
+    cp -r ${finalAttrs.contents}/usr/share/icons $out/share
 
     mkdir -p $out/etc/udev/rules.d/
     # https://get.vial.today/manual/linux-udev.html#universal-vial-udev-rule
@@ -35,4 +31,4 @@ appimageTools.wrapType2 {
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+})
