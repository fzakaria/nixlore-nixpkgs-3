From: "ash lea" <ashlea@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gmrender-resurrect: cc96ede -> v0.0.8
Date: Sun, 20 Oct 2019 22:14:34 +0000
Message-ID: <71474.patch.464ee6c5be05@nixpkgs.nixlore.dev>
In-Reply-To: <71474@nixpkgs.nixlore.dev>
References: <71474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71474/commits/464ee6c5be05e7a83dcd53882a447efb03b78889
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/gmrender-resurrect/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/gmrender-resurrect/default.nix b/pkgs/tools/networking/gmrender-resurrect/default.nix
index be1ca9f265d4..df5a37c883a5 100644
--- a/pkgs/tools/networking/gmrender-resurrect/default.nix
+++ b/pkgs/tools/networking/gmrender-resurrect/default.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, autoconf, automake, pkgconfig, makeWrapper
+{ stdenv, fetchFromGitHub, fetchpatch, autoconf, automake, pkgconfig, makeWrapper
 , gstreamer, gst-plugins-base, gst-plugins-good, gst-plugins-bad, gst-plugins-ugly, gst-libav, libupnp }:
 
-let version = "4f221e6b85abf85957b547436e982d7a501a1718"; in
+let version = "v0.0.8"; in
 
 stdenv.mkDerivation {
   pname = "gmrender-resurrect";
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
     owner = "hzeller";
     repo = "gmrender-resurrect";
     rev = version;
-    sha256 = "1dmdhyz27bh74qmvncfd3kw7zqwnd05bhxcfjjav98z5qrxdygj4";
+    sha256 = "14i5jrry6qiap5l2x2jqj7arymllajl3wgnk29ccvr8d45zp4jn1";
   };
 
   preConfigurePhases = "autoconfPhase";
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
 
   postInstall = ''
     for prog in "$out/bin/"*; do
-        wrapProgram "$prog" --suffix GST_PLUGIN_SYSTEM_PATH : "${gst-plugins-base}/lib/gstreamer-1.0:${gst-plugins-good}/lib/gstreamer-1.0:${gst-plugins-bad}/lib/gstreamer-1.0:${gst-plugins-ugly}/lib/gstreamer-1.0:${gst-libav}/lib/gstreamer-1.0"
+        wrapProgram "$prog" --suffix GST_PLUGIN_SYSTEM_PATH_1_0 : "${gstreamer}/lib/gstreamer-1.0:${gst-plugins-base}/lib/gstreamer-1.0:${gst-plugins-good}/lib/gstreamer-1.0:${gst-plugins-bad}/lib/gstreamer-1.0:${gst-plugins-ugly}/lib/gstreamer-1.0:${gst-libav}/lib/gstreamer-1.0"
     done
   '';
 
@@ -32,7 +32,6 @@ stdenv.mkDerivation {
     homepage = https://github.com/hzeller/gmrender-resurrect;
     license = licenses.gpl2;
     platforms = platforms.linux;
-    broken = true;
     maintainers = [ maintainers.koral ];
   };
 }
