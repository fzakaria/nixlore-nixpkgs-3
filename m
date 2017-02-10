From: =?utf-8?q?Carles_Pag=C3=A8s?= <page@ruiec.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft: try to update launcher
Date: Fri, 10 Feb 2017 11:02:47 +0000
Message-ID: <22617.patch.9d5abd202457@nixpkgs.nixlore.dev>
In-Reply-To: <22617@nixpkgs.nixlore.dev>
References: <22617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22617/commits/9d5abd2024570173c960a92c515f8b52e8e7656a
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft/default.nix | 60 ++++++++++++++++++++------------
 pkgs/top-level/all-packages.nix  |  2 +-
 2 files changed, 38 insertions(+), 24 deletions(-)

diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
index ebf04ec75363..59519d61a392 100644
--- a/pkgs/games/minecraft/default.nix
+++ b/pkgs/games/minecraft/default.nix
@@ -1,12 +1,13 @@
-{ stdenv, fetchurl, makeDesktopItem
-, jre, libX11, libXext, libXcursor, libXrandr, libXxf86vm
-, openjdk
-, mesa, openal
-, useAlsa ? false, alsaOss ? null }:
+{ stdenv, fetchurl, makeDesktopItem, makeWrapper
+, libX11, libXext, libXcursor, libXrandr, libXcomposite, libXdamage, libXfixes
+, libXi, libXrender, libXScrnSaver, libXtst, gtk2, gdk_pixbuf
+, gcc6, icu, freetype, GConf, libpulseaudio, alsaLib, cups, dbus, atk
+, glib, fontconfig, nss, pango, cairo, expat, nspr, pciutils
+, jre
+, mesa, openal #still needed? not in deps yet
+}:
 with stdenv.lib;
 
-assert useAlsa -> alsaOss != null;
-
 let
   desktopItem = makeDesktopItem {
     name = "minecraft";
@@ -17,37 +18,50 @@ let
     genericName = "minecraft";
     categories = "Game;";
   };
+  deps = [ libX11 libXext libXcursor libXrandr libXcomposite libXdamage libXfixes
+    libXi libXrender libXScrnSaver libXtst gtk2 gdk_pixbuf
+    gcc6.cc icu freetype GConf libpulseaudio alsaLib cups dbus atk
+    glib fontconfig nss pango cairo expat nspr pciutils ];
 
 in stdenv.mkDerivation {
-  name = "minecraft-2015.07.24";
+  name = "minecraft-2.0.759"; #launcher version
 
   src = fetchurl {
-    url = "https://s3.amazonaws.com/Minecraft.Download/launcher/Minecraft.jar";
-    sha256 = "04pj4l5q0a64jncm2kk45r7nxnxa2z9n110dcxbbahdi6wk0png8";
+    url = "https://launcher.mojang.com/mc-staging/download/Minecraft_staging.tar.gz";
+    sha256 = "0d4g122as9c297jfh4fn69nvqva6kfrf16xwsg199ligv7cplzrg";
   };
 
-  phases = "installPhase";
+  nativeBuildInputs = [ makeWrapper ];
+
+  phases = "unpackPhase installPhase";
+
+  unpackPhase = ''
+    set -x
+    tar xf $src
+  '';
 
   installPhase = ''
     set -x
-    mkdir -pv $out/bin
-    cp -v $src $out/minecraft.jar
+    mkdir -pv $out/share/minecraft
+    mv -v minecraft-launcher*/* $out/share/minecraft
+
+    patchelf \
+      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath $out/share/minecraft $out/share/minecraft/launcher
 
-    cat > $out/bin/minecraft << EOF
-    #!${stdenv.shell}
+    patchelf \
+      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      $out/share/minecraft/chrome-sandbox
 
-    export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:${makeLibraryPath [ libX11 libXext libXcursor libXrandr libXxf86vm mesa openal ]}
-    ${if useAlsa then "${alsaOss}/bin/aoss" else "" } \
-      ${jre}/bin/java -jar $out/minecraft.jar
-    EOF
+    wrapProgram $out/share/minecraft/launcher \
+      --prefix LD_LIBRARY_PATH : "${makeLibraryPath deps}" \
+      --prefix PATH : "${jre}/bin"
 
-    chmod +x $out/bin/minecraft
+    mkdir -pv $out/bin
+    ln -s $out/share/minecraft/minecraft-launcher.sh $out/bin/minecraft
 
     mkdir -p $out/share/applications
     ln -s ${desktopItem}/share/applications/* $out/share/applications/
-
-    ${openjdk}/bin/jar xf $out/minecraft.jar favicon.png
-    install -D favicon.png $out/share/icons/hicolor/32x32/apps/minecraft.png
   '';
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a16ecc797beb..1a1ad2ec249c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16148,7 +16148,7 @@ with pkgs;
   micropolis = callPackage ../games/micropolis { };
 
   minecraft = callPackage ../games/minecraft {
-    useAlsa = config.minecraft.alsa or false;
+    inherit (gnome2) GConf;
   };
 
   minecraft-server = callPackage ../games/minecraft-server { };
