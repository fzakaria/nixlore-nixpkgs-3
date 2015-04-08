From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: refactor, add desktop file & add icon
Date: Wed, 08 Apr 2015 11:57:04 +0000
Message-ID: <7263.patch.344ccc7faaee@nixpkgs.nixlore.dev>
In-Reply-To: <7263@nixpkgs.nixlore.dev>
References: <7263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7263/commits/344ccc7faaee7116125e717a7bed419ee3929072
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mumble/default.nix             | 55 +++++++++++--------
 1 file changed, 33 insertions(+), 22 deletions(-)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index bf03fe3267d2..358a0bb12288 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -1,11 +1,8 @@
-{ stdenv, fetchurl, qt4, boost, protobuf, libsndfile
-, speex, libopus, avahi, pkgconfig
-, jackSupport ? false
-, jack2 ? null
-, speechdSupport ? false
-, speechd ? null
-, pulseSupport ? false
-, pulseaudio ? null
+{ stdenv, fetchurl, pkgconfig
+, avahi, boost, libopus, libsndfile, protobuf, qt4, speex
+, jackSupport ? false, jack2 ? null
+, speechdSupport ? false, speechd ? null
+, pulseSupport ? false, pulseaudio ? null
 }:
 
 assert jackSupport -> jack2 != null;
@@ -27,32 +24,46 @@ stdenv.mkDerivation rec {
 
   patches = optional jackSupport ./mumble-jack-support.patch;
 
+  configureFlags = [
+    "CONFIG+=shared"
+    "CONFIG+=no-g15"
+    "CONFIG+=packaged"
+    "CONFIG+=no-update"
+    "CONFIG+=no-server"
+    "CONFIG+=no-embed-qt-translations"
+    "CONFIG+=bundled-celt"
+    "CONFIG+=no-bundled-opus"
+    "CONFIG+=no-bundled-speex"
+  ] ++ optional (!speechdSupport) "CONFIG+=no-speechd"
+    ++ optional jackSupport "CONFIG+=no-oss CONFIG+=no-alsa CONFIG+=jackaudio";
+
   configurePhase = ''
-    qmake CONFIG+=no-g15 CONFIG+=no-update CONFIG+=no-server \
-      CONFIG+=no-embed-qt-translations CONFIG+=packaged \
-      CONFIG+=bundled-celt CONFIG+=no-bundled-opus \
-      ${optionalString (!speechdSupport) "CONFIG+=no-speechd"} \
-      ${optionalString jackSupport "CONFIG+=no-oss CONFIG+=no-alsa CONFIG+=jackaudio"} \
-      CONFIG+=no-bundled-speex
+    qmake $configureFlags
   '';
 
+  nativeBuildInputs = [ pkgconfig ];
 
-  buildInputs = [ qt4 boost protobuf libsndfile speex
-    libopus avahi pkgconfig ]
-    ++ (optional jackSupport jack2)
-    ++ (optional speechdSupport speechd)
-    ++ (optional pulseSupport pulseaudio);
+  buildInputs = [ avahi boost libopus libsndfile protobuf qt4 speex ]
+    ++ optional jackSupport jack2
+    ++ optional speechdSupport speechd
+    ++ optional pulseSupport pulseaudio;
 
   installPhase = ''
     mkdir -p $out
     cp -r ./release $out/bin
+
+    mkdir -p $out/share/applications
+    cp scripts/mumble.desktop $out/share/applications
+
+    mkdir -p $out/share/icons
+    cp icons/mumble.svg $out/share/icons
   '';
 
-  meta = with stdenv.lib; { 
-    homepage = "http://mumble.sourceforge.net/";
+  meta = with stdenv.lib; {
     description = "Low-latency, high quality voice chat software";
+    homepage = "http://mumble.sourceforge.net/";
     license = licenses.bsd3;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ viric ];
+    platforms = platforms.linux;
   };
 }
