From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fixup! gstreamer: remove top-level aliases
Date: Sun, 31 Jul 2016 14:47:22 +0000
Message-ID: <17401.patch.de6b23568be8@nixpkgs.nixlore.dev>
In-Reply-To: <17401@nixpkgs.nixlore.dev>
References: <17401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17401/commits/de6b23568be81c0fd60e09917e6a2af54e5e8545
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/gnash/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/gnash/default.nix b/pkgs/applications/video/gnash/default.nix
index 5b29cbe24b51..4e0e45e3127b 100644
--- a/pkgs/applications/video/gnash/default.nix
+++ b/pkgs/applications/video/gnash/default.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
         ming dejagnu python perl haxe swftools
       ]);
 
-  preConfigure =
+  preConfigure = with gst_all;
     '' configureFlags="                                         \
          --with-sdl-incl=${SDL.dev}/include/SDL                     \
          --with-npapi-plugindir=$out/plugins                    \
@@ -70,10 +70,10 @@ stdenv.mkDerivation rec {
          --without-gconf
          --enable-gui=gtk"
 
-       # In `libmedia', Gnash compiles with "-I$gst-plugins-base/include",
-       # whereas it really needs "-I$gst-plugins-base/include/gstreamer-0.10".
+       # In `libmedia', Gnash compiles with "-I${gst-plugins-base}/include",
+       # whereas it really needs "-I${gst-plugins-base}/include/gstreamer-0.10".
        # Work around this using GCC's $CPATH variable.
-       export CPATH="${gst_all.gst-plugins-base}/include/gstreamer-0.10:${gst_all.gst-plugins-good}/include/gstreamer-0.10"
+       export CPATH="${gst-plugins-base}/include/gstreamer-0.10:${gst-plugins-good}/include/gstreamer-0.10"
        echo "\$CPATH set to \`$CPATH'"
 
        echo "\$GST_PLUGIN_PATH set to \`$GST_PLUGIN_PATH'"
