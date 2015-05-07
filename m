From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] baresip: refactor add opus support remove oss support update makeflags
Date: Thu, 07 May 2015 15:48:04 +0000
Message-ID: <7749.patch.0469cbbe3b01@nixpkgs.nixlore.dev>
In-Reply-To: <7749@nixpkgs.nixlore.dev>
References: <7749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7749/commits/0469cbbe3b01694dbbae21b5e5fa434ffb53236f
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/baresip/default.nix    | 104 ++++++++++++------
 1 file changed, 70 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/baresip/default.nix b/pkgs/applications/networking/instant-messengers/baresip/default.nix
index db24670d9699..aecda657b046 100644
--- a/pkgs/applications/networking/instant-messengers/baresip/default.nix
+++ b/pkgs/applications/networking/instant-messengers/baresip/default.nix
@@ -1,49 +1,85 @@
-{stdenv, fetchurl, zlib, openssl, libre, librem, pkgconfig
-, cairo, mpg123, gstreamer, gst_ffmpeg, gst_plugins_base, gst_plugins_bad
-, gst_plugins_good, alsaLib, SDL, libv4l, celt, libsndfile, srtp, ffmpeg
-, gsm, speex, portaudio, spandsp, libuuid
+{ stdenv, fetchurl, pkgconfig
+, alsaLib, cairo, celt, ffmpeg, gsm, gst_ffmpeg, gst_plugins_bad
+, gst_plugins_base, gst_plugins_good, gstreamer, libopus, libre, librem
+, libsndfile, libuuid, libv4l, mpg123, openssl, portaudio, SDL, spandsp
+, speex, srtp, zlib
 }:
+
 stdenv.mkDerivation rec {
-  version = "0.4.12";
-  name = "baresip-${version}";
+  name = "baresip-0.4.12";
+
   src=fetchurl {
-    url = "http://www.creytiv.com/pub/baresip-${version}.tar.gz";
+    url = "http://www.creytiv.com/pub/${name}.tar.gz";
     sha256 = "0f4jfpyvlgvq47yha3ys3kbrpd6c20yxaqki70hl6b91jbhmq9i2";
   };
-  buildInputs = [zlib openssl libre librem pkgconfig
-    cairo mpg123 gstreamer gst_ffmpeg gst_plugins_base gst_plugins_bad gst_plugins_good
-    alsaLib SDL libv4l celt libsndfile srtp ffmpeg gsm speex portaudio spandsp libuuid
-    ];
+
   makeFlags = [
     "LIBRE_MK=${libre}/share/re/re.mk"
     "LIBRE_INC=${libre}/include/re"
     "LIBRE_SO=${libre}/lib"
     "LIBREM_PATH=${librem}"
-    ''PREFIX=$(out)''
+    "PREFIX=$(out)"
     "USE_VIDEO=1"
 
-    "USE_ALSA=1" "USE_AMR=1" "USE_CAIRO=1" "USE_CELT=1" 
-    "USE_CONS=1" "USE_EVDEV=1" "USE_FFMPEG=1"  "USE_GSM=1" "USE_GST=1" 
-    "USE_L16=1" "USE_MPG123=1" "USE_OSS=1" "USE_PLC=1" 
-    "USE_PORTAUDIO=1" "USE_SDL=1" "USE_SNDFILE=1" "USE_SPEEX=1" 
-    "USE_SPEEX_AEC=1" "USE_SPEEX_PP=1" "USE_SPEEX_RESAMP=1" "USE_SRTP=1" 
-    "USE_STDIO=1" "USE_SYSLOG=1" "USE_UUID=1" "USE_V4L2=1" "USE_X11=1"
-
-    "USE_BV32=" "USE_COREAUDIO=" "USE_G711=" "USE_G722=" "USE_G722_1=" 
-    "USE_ILBC=" "USE_OPUS=" "USE_SILK=" 
-  ]
-  ++ stdenv.lib.optional (stdenv.cc.cc != null) "SYSROOT_ALT=${stdenv.cc.cc}"
-  ++ stdenv.lib.optional (stdenv.cc.libc != null) "SYSROOT=${stdenv.cc.libc}"
-  ;
+    "USE_ALSA=1"
+    "USE_AMR=1"
+    "USE_AVCAPTURE="
+    "USE_AVCODEC=1"
+    "USE_AVFORMAT=1"
+    "USE_BV32="
+    "USE_CAIRO=1"
+    "USE_CELT=1"
+    "USE_CONS=1"
+    "USE_COREAUDIO="
+    "USE_EVDEV=1"
+    "USE_G711="
+    "USE_G722="
+    "USE_G722_1="
+    "USE_G726="
+    "USE_GSM=1"
+    "USE_GST=1"
+    "USE_ILBC="
+    "USE_ISAC="
+    "USE_L16=1"
+    "USE_LIBSRTP="
+    "USE_MPG123=1"
+    "USE_OPUS=1"
+    "USE_OSS="
+    "USE_PLC=1"
+    "USE_PORTAUDIO=1"
+    "USE_SDL=1"
+    "USE_SILK="
+    "USE_SNDFILE=1"
+    "USE_SPEEX=1"
+    "USE_SPEEX_AEC=1"
+    "USE_SPEEX_PP=1"
+    "USE_SPEEX_RESAMP=1"
+    "USE_SRTP=1"
+    "USE_STDIO=1"
+    "USE_SYSLOG=1"
+    "USE_UUID=1"
+    "USE_V4L="
+    "USE_V4L2=1"
+    "USE_WINWAVE="
+    "USE_X11=1"
+  ] ++ stdenv.lib.optional (stdenv.cc.cc != null) "SYSROOT_ALT=${stdenv.cc.cc}"
+    ++ stdenv.lib.optional (stdenv.cc.libc != null) "SYSROOT=${stdenv.cc.libc}";
+
   NIX_CFLAGS_COMPILE='' -I${librem}/include/rem -I${gsm}/include/gsm '';
-  meta = {
-    homepage = "http://www.creytiv.com/baresip.html";
-    platforms = with stdenv.lib.platforms; linux;
-    maintainers = with stdenv.lib.maintainers; [raskin];
-    license = with stdenv.lib.licenses; bsd3;
-    inherit version;
-    downloadPage = "http://www.creytiv.com/pub/";
-    updateWalker = true;
-    downloadURLRegexp = "/baresip-.*[.]tar[.].*";
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [
+    alsaLib cairo celt ffmpeg gsm gst_ffmpeg gst_plugins_bad gst_plugins_base
+    gst_plugins_good gstreamer libopus libre librem libsndfile libuuid libv4l
+    mpg123 openssl portaudio SDL spandsp speex srtp zlib
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Baresip is a portable and modular SIP User-Agent";
+    homepage = http://www.creytiv.com/baresip.html;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ raskin ];
+    platforms = platforms.linux;
   };
 }
