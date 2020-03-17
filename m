From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripcord: make version overriding easier by allowing version and hash overrides
Date: Tue, 17 Mar 2020 18:52:10 +0000
Message-ID: <82799.patch.de671f810b37@nixpkgs.nixlore.dev>
In-Reply-To: <82799@nixpkgs.nixlore.dev>
References: <82799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82799/commits/de671f810b3700ecca0ad42745760beca0fb266a
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/ripcord/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
index 16cf7f5fc779..e8a8cb93b19f 100755
--- a/pkgs/applications/networking/instant-messengers/ripcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
@@ -6,11 +6,12 @@
 mkDerivation rec {
   pname = "ripcord";
   version = "0.4.24";
+  imageHash = "0rscmnwxvbdl0vfx1pz7x5gxs9qsjk905zmcad4f330j5l5m227z";
 
   src = let
     appimage = fetchurl {
       url = "https://cancel.fm/dl/Ripcord-${version}-x86_64.AppImage";
-      sha256 = "0rscmnwxvbdl0vfx1pz7x5gxs9qsjk905zmcad4f330j5l5m227z";
+      sha256 = "${imageHash}";
       name = "${pname}-${version}.AppImage";
     };
   in appimageTools.extract {
@@ -31,21 +32,21 @@ mkDerivation rec {
     runHook preInstall
 
     mkdir -p $out
-    cp -r ${src}/{qt.conf,translations,twemoji.ripdb} $out
+    cp -r $src/{qt.conf,translations,twemoji.ripdb} $out
 
     for size in 16 32 48 64 72 96 128 192 256 512 1024; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
-      convert -resize "$size"x"$size" ${src}/Ripcord_Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/ripcord.png
+      convert -resize "$size"x"$size" $src/Ripcord_Icon.png $out/share/icons/hicolor/"$size"x"$size"/apps/ripcord.png
     done
 
     desktop-file-install --dir $out/share/applications \
       --set-key Exec --set-value ripcord \
       --set-key Icon --set-value ripcord \
       --set-key Comment --set-value "${meta.description}" \
-      ${src}/Ripcord.desktop
+      $src/Ripcord.desktop
     mv $out/share/applications/Ripcord.desktop $out/share/applications/ripcord.desktop
 
-    install -Dm755 ${src}/Ripcord $out/Ripcord
+    install -Dm755 $src/Ripcord $out/Ripcord
     patchelf --replace-needed libsodium.so.18 libsodium.so $out/Ripcord
     makeQtWrapper $out/Ripcord $out/bin/ripcord \
       --run "cd $out" \
