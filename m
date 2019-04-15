From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mpd: add sndio support
Date: Mon, 15 Apr 2019 23:59:12 +0000
Message-ID: <59652.patch.039bdaf4aec0@nixpkgs.nixlore.dev>
In-Reply-To: <59652@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652/commits/039bdaf4aec0db39e4b61e0adde07aee64addb6e
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 740fd4739ab7..a4406d093294 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -21,6 +21,7 @@
 , lameSupport ? true, lame
 , pulseaudioSupport ? true, libpulseaudio
 , jackSupport ? true, libjack2
+, sndioSupport ? true, libsndio
 , gmeSupport ? true, game-music-emu
 , icuSupport ? true, icu
 , clientSupport ? true, mpd_clientlib
@@ -79,6 +80,7 @@ in stdenv.mkDerivation rec {
     ++ opt zipSupport zziplib
     ++ opt (!stdenv.isDarwin && pulseaudioSupport) libpulseaudio
     ++ opt (!stdenv.isDarwin && jackSupport) libjack2
+    ++ opt sndioSupport libsndio
     ++ opt gmeSupport game-music-emu
     ++ opt icuSupport icu
     ++ opt clientSupport mpd_clientlib
@@ -114,6 +116,7 @@ in stdenv.mkDerivation rec {
       (mkFlag lameSupport "lame-encoder")
       (mkFlag (!stdenv.isDarwin && pulseaudioSupport) "pulse")
       (mkFlag (!stdenv.isDarwin && jackSupport) "jack")
+      (mkFlag sndioSupport "sndio")
       (mkFlag stdenv.isDarwin "osx")
       (mkFlag icuSupport "icu")
       (mkFlag gmeSupport "gme")
