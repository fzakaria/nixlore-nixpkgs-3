From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: build without electron_5 dependency
Date: Thu, 19 Sep 2019 01:06:51 +0000
Message-ID: <69065.patch.7ff74cb8d70e@nixpkgs.nixlore.dev>
In-Reply-To: <69065@nixpkgs.nixlore.dev>
References: <69065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69065/commits/7ff74cb8d70e56ff9ffab17c049228ffae427d1e
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/typora/default.nix | 39 ++++++++++++--------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
index 7273b7252ca7..f0abdb2d3022 100644
--- a/pkgs/applications/editors/typora/default.nix
+++ b/pkgs/applications/editors/typora/default.nix
@@ -1,4 +1,10 @@
-{ stdenv, fetchurl, makeWrapper, electron_5, dpkg, gtk3, glib, gsettings-desktop-schemas, wrapGAppsHook }:
+{ stdenv, fetchurl
+, dpkg, atomEnv, makeWrapper, wrapGAppsHook, autoPatchelfHook
+, glib, gtk3, gsettings-desktop-schemas
+, systemd, fontconfig
+, withPandoc ? false, pandoc }:
+
+with stdenv.lib;
 
 stdenv.mkDerivation rec {
   pname = "typora";
@@ -13,43 +19,46 @@ stdenv.mkDerivation rec {
     dpkg
     makeWrapper
     wrapGAppsHook
+
+    atomEnv.packages
+    autoPatchelfHook
   ];
 
   buildInputs = [
     glib
-    gsettings-desktop-schemas
     gtk3
+    gsettings-desktop-schemas
   ];
 
-  unpackPhase = "dpkg-deb -x $src .";
-
-  dontWrapGApps = true;
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share
+    mkdir -p $out/bin $out/lib $out/share
     {
       cd usr
-      mv share/typora/resources/app $out/share/typora
-      mv share/{applications,icons,doc} $out/share/
+      mv share/typora $out/lib
+      mv share/{doc,icons,applications} $out/share/
     }
 
+    ln -sT $out/lib/typora/Typora $out/bin/typora
+
     runHook postInstall
   '';
 
-  postFixup = ''
-    makeWrapper ${electron_5}/bin/electron $out/bin/typora \
-      --add-flags $out/share/typora \
-      "''${gappsWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ]}"
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${makeLibraryPath [ systemd fontconfig stdenv.cc.cc ]})
+    ${optionalString withPandoc ''gappsWrapperArgs+=(--prefix PATH : "${pandoc}/bin")''} \
   '';
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "A minimal Markdown reading & writing app";
     homepage = https://typora.io;
     license = licenses.unfree;
     maintainers = with maintainers; [ jensbin worldofpeace ];
-    platforms = [ "x86_64-linux"];
+    platforms = [ "x86_64-linux" ];
   };
 }
