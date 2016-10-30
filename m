From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x42-plugins: 20160619 -> 20160825
Date: Sun, 30 Oct 2016 01:08:05 +0000
Message-ID: <19983.patch.6c9e8efadc02@nixpkgs.nixlore.dev>
In-Reply-To: <19983@nixpkgs.nixlore.dev>
References: <19983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19983/commits/6c9e8efadc02699e457200b42f3951206cfa0b6e
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/x42-plugins/default.nix             | 36 +++++++++----------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/audio/x42-plugins/default.nix b/pkgs/applications/audio/x42-plugins/default.nix
index 2c3d4b91f258..64ffeced13de 100644
--- a/pkgs/applications/audio/x42-plugins/default.nix
+++ b/pkgs/applications/audio/x42-plugins/default.nix
@@ -1,32 +1,30 @@
-{ stdenv, fetchurl, pkgconfig, fetchgit
+{ stdenv, fetchurl, pkgconfig
 , libltc, libsndfile, libsamplerate, ftgl, freefont_ttf, libjack2
 , mesa_glu, lv2, mesa, gtk2, cairo, pango, fftwFloat, zita-convolver }:
 
 stdenv.mkDerivation rec {
-  version = "20160619";
+  version = "20160825";
   name = "x42-plugins-${version}";
 
   src = fetchurl {
     url = "http://gareus.org/misc/x42-plugins/${name}.tar.xz";
-    sha256 = "1ald0c5xbfkdq6g5xwyy8wmbi636m3k3gqrq16kbh46g0kld1as9";
+    sha256 = "13ln5ccmrrc07ykfp040389av60dlgqz1kh6vfjkga6sq7z51msr";
   };
 
-  buildInputs = [
-    mesa_glu ftgl freefont_ttf libjack2 libltc libsndfile libsamplerate
-    lv2 mesa gtk2 cairo pango fftwFloat pkgconfig  zita-convolver
-  ];
+  buildInputs = [ mesa_glu ftgl freefont_ttf libjack2 libltc libsndfile libsamplerate lv2 mesa gtk2 cairo pango fftwFloat pkgconfig  zita-convolver];
 
-  makeFlags = [
-    "PREFIX=$(out)"
-    "FONTFILE=${freefont_ttf}/share/fonts/truetype/FreeSansBold.ttf"
-    "LIBZITACONVOLVER=${zita-convolver}/include/zita-convolver.h"
-  ];
+  makeFlags = [ "PREFIX=$(out)" "FONTFILE=${freefont_ttf}/share/fonts/truetype/FreeSansBold.ttf" ];
 
-  meta = with stdenv.lib; {
-    description = "Collection of LV2 plugins by Robin Gareus";
-    homepage = https://github.com/x42/x42-plugins;
-    maintainers = with maintainers; [ magnetophon ];
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-  };
+  patchPhase = ''
+    patchShebangs ./stepseq.lv2/gridgen.sh
+    sed -i 's|/usr/include/zita-convolver.h|${zita-convolver}/include/zita-convolver.h|g' ./convoLV2/Makefile
+  '';
+
+  meta = with stdenv.lib;
+    { description = "Collection of LV2 plugins by Robin Gareus";
+      homepage = https://github.com/x42/x42-plugins;
+      maintainers = with maintainers; [ magnetophon ];
+      license = licenses.gpl2;
+      platforms = platforms.linux;
+    };
 }
