From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terminus: 1.0.0-alpha.42 -> 1.0.106
Date: Tue, 14 Apr 2020 10:08:25 +0000
Message-ID: <85212.patch.98bd624a7343@nixpkgs.nixlore.dev>
In-Reply-To: <85212@nixpkgs.nixlore.dev>
References: <85212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85212/commits/98bd624a73434d3cd3c30887e5f7f3247e63d6fa
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm removing myself as maintainer since I don't use terminus anymore.
Closes #85179
---
 pkgs/applications/misc/terminus/default.nix | 102 ++++++++++++++++----
 1 file changed, 84 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/misc/terminus/default.nix b/pkgs/applications/misc/terminus/default.nix
index fce46d120de5..f7cfb31552c3 100644
--- a/pkgs/applications/misc/terminus/default.nix
+++ b/pkgs/applications/misc/terminus/default.nix
@@ -1,22 +1,82 @@
-{ stdenv, lib, fetchurl, dpkg, gnome2, gtk2, atk, glib, pango, gdk-pixbuf, cairo
-, freetype, fontconfig, dbus, libXi, libXcursor, libXdamage, libXrandr
-, libXcomposite, libXext, libXfixes, libXrender, libX11, libXtst, libXScrnSaver
-, libxcb, makeWrapper, nodejs
-, nss, nspr, alsaLib, cups, expat, systemd, libpulseaudio }:
-
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+, gtk3
+, atk
+, at-spi2-atk
+, at-spi2-core
+, glib
+, pango
+, gdk-pixbuf
+, cairo
+, freetype
+, fontconfig
+, dbus
+, libXi
+, libXcursor
+, libXdamage
+, libXrandr
+, libXcomposite
+, libXext
+, libXfixes
+, libXrender
+, libX11
+, libXtst
+, libXScrnSaver
+, libxcb
+, makeWrapper
+, nodejs
+, nss
+, nspr
+, alsaLib
+, cups
+, expat
+, systemd
+, libpulseaudio
+}:
 let
   libPath = stdenv.lib.makeLibraryPath [
-    stdenv.cc.cc gtk2 atk glib pango gdk-pixbuf cairo freetype fontconfig dbus
-    libXi libXcursor libXdamage libXrandr libXcomposite libXext libXfixes libxcb
-    libXrender libX11 libXtst libXScrnSaver gnome2.GConf nss nspr alsaLib cups expat systemd libpulseaudio
+    stdenv.cc.cc
+    gtk3
+    atk
+    at-spi2-atk
+    at-spi2-core
+    glib
+    pango
+    gdk-pixbuf
+    cairo
+    freetype
+    fontconfig
+    dbus
+    libXi
+    libXcursor
+    libXdamage
+    libXrandr
+    libXcomposite
+    libXext
+    libXfixes
+    libxcb
+    libXrender
+    libX11
+    libXtst
+    libXScrnSaver
+    nss
+    nspr
+    alsaLib
+    cups
+    expat
+    systemd
+    libpulseaudio
   ];
 in
 stdenv.mkDerivation rec {
-  version = "1.0.0-alpha.42";
+
+  version = "1.0.106";
   pname = "terminus";
   src = fetchurl {
-    url = "https://github.com/Eugeny/terminus/releases/download/v${version}/terminus_${version}_amd64.deb";
-    sha256 = "1r5n75n71zwahg4rxlnf9qzrb0651gxv0987m6bykqmfpnw91nmb";
+    url = "https://github.com/Eugeny/terminus/releases/download/v${version}/terminus-${version}-linux.deb";
+    sha256 = "1kfkw6is2y4fmv115msd9sfn8qfyf3prxx59zlq7411ddz5xmfzg";
   };
   buildInputs = [ dpkg makeWrapper ];
   unpackPhase = ''
@@ -28,16 +88,22 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/bin"
     mv opt "$out/"
     ln -s "$out/opt/Terminus/terminus" "$out/bin/terminus"
-    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:\$ORIGIN" "$out/opt/Terminus/terminus"
+
+    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
+        "$out/opt/Terminus/terminus"
+
+    wrapProgram $out/bin/terminus \
+        "''${gappsWrapperArgs[@]}" \
+        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
+        --prefix LD_LIBRARY_PATH : ${libPath}
     mv usr/* "$out/"
-    wrapProgram $out/bin/terminus --prefix PATH : ${lib.makeBinPath [ nodejs ]}
   '';
   dontPatchELF = true;
   meta = with lib; {
     description = "A terminal for a more modern age";
-    homepage    = https://eugeny.github.io/terminus/;
-    maintainers = with maintainers; [ jlesquembre ];
-    license     = licenses.mit;
-    platforms   = [ "x86_64-linux" ];
+    homepage = "https://eugeny.github.io/terminus/";
+    maintainers = with maintainers; [];
+    license = licenses.mit;
+    platforms = [ "x86_64-linux" ];
   };
 }
