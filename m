From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] mplayer, mplayer2: cleanup, start using config. MPlayerPlugin: use callPackage, do depend on mplayer
Date: Tue, 24 Mar 2015 22:17:33 +0000
Message-ID: <6969.patch.d7235473cec0@nixpkgs.nixlore.dev>
In-Reply-To: <6969@nixpkgs.nixlore.dev>
References: <6969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6969/commits/d7235473cec0d94df3a157af1df195d30d7d0148
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mozilla-plugins/mplayerplug-in/default.nix     |  5 +++--
 pkgs/top-level/all-packages.nix                    | 14 +++++---------
 2 files changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/mplayerplug-in/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/mplayerplug-in/default.nix
index 105e5904715c..0568e6dad51e 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/mplayerplug-in/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/mplayerplug-in/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, pkgconfig, browser, libXpm, gettext}:
+{stdenv, fetchurl, pkgconfig, browser, libXpm, gettext, mplayer}:
 
 stdenv.mkDerivation rec {
   name = "mplayerplug-in-3.55";
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
      else "");
 
   buildInputs = [ pkgconfig browser (browser.gtk) libXpm gettext ];
-  
+  propagatedUserEnvPkgs = [ mplayer ];
+
   installPhase = ''
     mkdir -p $out/lib/mozilla/plugins
     cp -p mplayerplug-in*.so mplayerplug-in*.xpt $out/lib/mozilla/plugins
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c988d8453c5..114f99633776 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11124,21 +11124,17 @@ let
 
   normalize = callPackage ../applications/audio/normalize { };
 
-  mplayer = callPackage ../applications/video/mplayer {
+  mplayer = callPackage ../applications/video/mplayer ({
     pulseSupport = config.pulseaudio or false;
-    vdpauSupport = config.mplayer.vdpauSupport or false;
-  };
+  } // (config.mplayer or {}));
 
-  mplayer2 = callPackage ../applications/video/mplayer2 {
+  mplayer2 = callPackage ../applications/video/mplayer2 ({
     ffmpeg = libav_9; # see https://trac.macports.org/ticket/44386
-  };
+  } // (config.mplayer2 or {}));
 
   MPlayerPlugin = browser:
-    import ../applications/networking/browsers/mozilla-plugins/mplayerplug-in {
+    callPackage ../applications/networking/browsers/mozilla-plugins/mplayerplug-in {
       inherit browser;
-      inherit fetchurl stdenv pkgconfig gettext;
-      inherit (xlibs) libXpm;
-      # !!! should depend on MPlayer
     };
 
   mpv = callPackage ../applications/video/mpv {
