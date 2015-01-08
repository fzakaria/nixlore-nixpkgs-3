From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpd: opus and proxy support, new option handling
Date: Thu, 08 Jan 2015 17:28:32 +0000
Message-ID: <5644.patch.4fce0d014703@nixpkgs.nixlore.dev>
In-Reply-To: <5644@nixpkgs.nixlore.dev>
References: <5644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5644/commits/4fce0d014703168965ad27277a4d7259185f3a31
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix    | 59 ++++++++++++++++++---------------
 pkgs/top-level/all-packages.nix | 42 ++++++++++++++++++++---
 2 files changed, 70 insertions(+), 31 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 0078b4af96ff..9ac12b7ee3ea 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -1,26 +1,28 @@
 { stdenv, fetchurl, pkgconfig, glib, systemd, boost
-, alsaSupport ? true, alsaLib
-, flacSupport ? true, flac
-, vorbisSupport ? true, libvorbis
-, madSupport ? true, libmad
-, id3tagSupport ? true, libid3tag
-, mikmodSupport ? true, libmikmod
-, shoutSupport ? true, libshout
-, sqliteSupport ? true, sqlite
-, curlSupport ? true, curl
-, audiofileSupport ? true, audiofile
-, bzip2Support ? true, bzip2
-, ffmpegSupport ? true, ffmpeg
-, fluidsynthSupport ? true, fluidsynth
-, zipSupport ? true, zziplib
-, samplerateSupport ? true, libsamplerate
-, mmsSupport ? true, libmms
-, mpg123Support ? true, mpg123
-, aacSupport ? true, faad2
-, pulseaudioSupport ? true, pulseaudio
-, jackSupport ? true, jack2
-, gmeSupport ? true, game-music-emu
-, icuSupport ? true, icu
+, alsaSupport, alsaLib
+, flacSupport, flac
+, vorbisSupport, libvorbis
+, madSupport, libmad
+, id3tagSupport, libid3tag
+, mikmodSupport, libmikmod
+, shoutSupport, libshout
+, sqliteSupport, sqlite
+, curlSupport, curl
+, audiofileSupport, audiofile
+, bzip2Support, bzip2
+, ffmpegSupport, ffmpeg
+, fluidsynthSupport, fluidsynth
+, zipSupport, zziplib
+, samplerateSupport, libsamplerate
+, mmsSupport, libmms
+, mpg123Support, mpg123
+, aacSupport, faad2
+, pulseaudioSupport, pulseaudio
+, jackSupport, jack2
+, gmeSupport, game-music-emu
+, icuSupport, icu
+, clientSupport, mpd_clientlib
+, opusSupport, libopus
 }:
 
 let
@@ -31,9 +33,10 @@ let
 
 in stdenv.mkDerivation rec {
   name = "mpd-${major}.${minor}";
+
   src = fetchurl {
-    url    = "http://www.musicpd.org/download/mpd/${major}/${name}.tar.gz";
-    sha256 = "1j3cv8b76bfj3ddpd29v3apb5025i87y5h5b4lrs2g5vqsgpvb6y";
+    url    = "http://www.musicpd.org/download/mpd/${major}/${name}.tar.xz";
+    sha256 = "0vzj365s4j0pw5w37lfhx3dmpkdp85driravsvx8rlrw0lii91a7";
   };
 
   buildInputs = [ pkgconfig glib boost ]
@@ -61,7 +64,9 @@ in stdenv.mkDerivation rec {
     ++ opt pulseaudioSupport pulseaudio
     ++ opt jackSupport jack2
     ++ opt gmeSupport game-music-emu
-    ++ opt icuSupport icu;
+    ++ opt icuSupport icu
+    ++ opt clientSupport mpd_clientlib
+    ++ opt opusSupport libopus;
 
   configureFlags =
     [ (mkFlag (!stdenv.isDarwin && alsaSupport) "alsa")
@@ -88,6 +93,8 @@ in stdenv.mkDerivation rec {
       (mkFlag stdenv.isDarwin "osx")
       (mkFlag icuSupport "icu")
       (mkFlag gmeSupport "gme")
+      (mkFlag clientSupport "libmpdclient")
+      (mkFlag opusSupport "opus")
       "--enable-debug"
     ]
     ++ opt stdenv.isLinux
@@ -101,7 +108,7 @@ in stdenv.mkDerivation rec {
     description = "A flexible, powerful daemon for playing music";
     homepage    = http://mpd.wikia.com/wiki/Music_Player_Daemon_Wiki;
     license     = licenses.gpl2;
-    maintainers = with maintainers; [ astsmtl fuuzetsu ];
+    maintainers = with maintainers; [ astsmtl fuuzetsu emery ];
     platforms   = platforms.unix;
 
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd09411733ab..1211655aa236 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8369,10 +8369,42 @@ let
   mod_python = pkgs.apacheHttpdPackages.mod_python;
   mod_wsgi = pkgs.apacheHttpdPackages.mod_wsgi;
 
-  mpd = callPackage ../servers/mpd {
-    aacSupport    = config.mpd.aacSupport or true;
-    ffmpegSupport = config.mpd.ffmpegSupport or true;
-  };
+  mpdOpts = opts: with builtins; listToAttrs (map
+    (name:
+      { inherit name;
+        value =
+          if hasAttr "mpd" config && hasAttr name config.mpd
+          then getAttr name config.mpd
+          else getAttr name opts;
+      }
+    ) (attrNames opts));
+
+  mpd = callPackage ../servers/mpd (mpdOpts {
+    aacSupport        = true;
+    alsaSupport       = true;
+    bzip2Support      = true;
+    audiofileSupport  = true;
+    clientSupport     = false; # Act as a proxy to another MPD instance.
+    curlSupport       = true;
+    ffmpegSupport     = true;
+    fluidsynthSupport = true;
+    flacSupport       = true;
+    gmeSupport        = true;
+    icuSupport        = true;
+    id3tagSupport     = true;
+    jackSupport       = config.jack or false;
+    madSupport        = true;
+    mikmodSupport     = true;
+    mmsSupport        = true;
+    mpg123Support     = true;
+    opusSupport       = true;
+    pulseaudioSupport = config.pulseaudio or true;
+    samplerateSupport = true;
+    shoutSupport      = true;
+    sqliteSupport     = true;
+    vorbisSupport     = true;
+    zipSupport        = true;
+  });
 
   mpd_clientlib = callPackage ../servers/mpd/clientlib.nix { };
 
@@ -10266,7 +10298,7 @@ let
   };
 
   dbvisualizer = callPackage ../applications/misc/dbvisualizer {};
-  
+
   dd-agent = callPackage ../tools/networking/dd-agent { inherit (pythonPackages) tornado; };
 
   deadbeef = callPackage ../applications/audio/deadbeef {
