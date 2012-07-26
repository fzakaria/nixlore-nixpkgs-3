From: "Alexander Foremny" <alexanderforemny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] attempt on Nix expression for xbmc
Date: Thu, 26 Jul 2012 10:49:08 +0000
Message-ID: <74.patch.db6b88a50b68@nixpkgs.nixlore.dev>
In-Reply-To: <74@nixpkgs.nixlore.dev>
References: <74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74/commits/db6b88a50b68aeae7a9967df3c261753aff7c6bd
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure fails while trying to lookup the sonames of some libraries.
---
 pkgs/applications/multimedia/xbmc/default.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/applications/multimedia/xbmc/default.nix

diff --git a/pkgs/applications/multimedia/xbmc/default.nix b/pkgs/applications/multimedia/xbmc/default.nix
new file mode 100644
index 000000000000..081d61087936
--- /dev/null
+++ b/pkgs/applications/multimedia/xbmc/default.nix
@@ -0,0 +1,25 @@
+{
+  stdenv, fetchurl, boost, mesa, glew, mysql, libass, libmpeg2, libmad,
+  libjpeg, libsamplerate, libogg, libvorbis, libmodplug, curl, flac, libgcrypt,
+  bzip2, libtiff, lzo, yajl, pkgconfig, fontconfig, fribidi, sqlite, libpng,
+  pcre, libcdio, freetype, jasper, SDL, SDL_mixer, SDL_image, alsaLib, dbus,
+  libbluray
+}:
+
+stdenv.mkDerivation {
+  buildInputs = [
+    boost mesa glew mysql libass libmpeg2 libmad libjpeg libsamplerate libogg
+    libvorbis libmodplug curl flac libgcrypt bzip2 libtiff lzo yajl pkgconfig
+    fontconfig fribidi sqlite libpng pcre libcdio freetype jasper SDL SDL_mixer
+    SDL_image alsaLib dbus libbluray
+  ];
+  name = "xbmc-11.0";
+  src = fetchurl {
+    url = http://mirrors.xbmc.org/releases/source/xbmc-11.0.tar.gz;
+    sha256 = "068bgg6h593xwwinyqy8wsn4hpz90ib59g0k5dpg4f31q48d7r8z";
+  };
+  configurePhase = ''
+    ./configure || cat config.log
+    exit 1
+  '';
+}
