From: "Spencer Janssen" <spencerjanssen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: 15.0 -> 15.1
Date: Tue, 18 Aug 2015 23:07:40 +0000
Message-ID: <9331.patch.f2ce6390004b@nixpkgs.nixlore.dev>
In-Reply-To: <9331@nixpkgs.nixlore.dev>
References: <9331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9331/commits/f2ce6390004b3bfdd647e8f3922befd2c0924487
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
index 09b33099139b..3fd3d31c18cc 100644
--- a/pkgs/applications/video/kodi/default.nix
+++ b/pkgs/applications/video/kodi/default.nix
@@ -37,17 +37,17 @@ assert rtmpSupport  -> rtmpdump != null;
 
 let
   rel = "Isengard";
-  ffmpeg_2_6_3 = fetchurl {
-    url = "https://github.com/xbmc/FFmpeg/archive/2.6.3-${rel}.tar.gz";
-    sha256 = "129nwrj9i758vz9xakpp68sm1l7z4in0krq6ayyqnpsnm54r9xlc";
+  ffmpeg_2_6_4 = fetchurl {
+    url = "https://github.com/xbmc/FFmpeg/archive/2.6.4-${rel}.tar.gz";
+    sha256 = "0gsjz8sr0dqq68gcln29xhz3h35n77769h1gb0ias0apmpaad1r4";
   };
 in stdenv.mkDerivation rec {
     name = "kodi-" + version;
-    version = "15.0";
+    version = "15.1";
 
     src = fetchurl {
       url = "https://github.com/xbmc/xbmc/archive/${version}-${rel}.tar.gz";
-      sha256 = "1zqdmqffjfr5219cvpbvq9v1z5p5pzi2m9xs9lzk4jz7rxrs3nr7";
+      sha256 = "0187qxzyq4nhzbcwbhi71j4bl5k7pwjryhklil90gy5ziw6n3ckj";
     };
 
     buildInputs = [
@@ -85,7 +85,7 @@ in stdenv.mkDerivation rec {
         --replace 'usr/share/zoneinfo' 'etc/zoneinfo'
       substituteInPlace tools/depends/target/ffmpeg/autobuild.sh \
         --replace "/bin/bash" "${bash}/bin/bash -ex"
-      cp ${ffmpeg_2_6_3} tools/depends/target/ffmpeg/ffmpeg-2.6.3-${rel}.tar.gz
+      cp ${ffmpeg_2_6_4} tools/depends/target/ffmpeg/ffmpeg-2.6.4-${rel}.tar.gz
     '';
 
     preConfigure = ''
