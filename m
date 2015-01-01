From: "Kurt Dietrich" <kurto@mac.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added jack support flag for mpd.
Date: Thu, 01 Jan 2015 19:49:20 +0000
Message-ID: <5522.patch.4e0160d296f1@nixpkgs.nixlore.dev>
In-Reply-To: <5522@nixpkgs.nixlore.dev>
References: <5522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5522/commits/4e0160d296f10a33a749eaaa59fafc4d1a54c00e
X-GitHub-Login: tarsierscripter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 4b1e8569cd91..ac8547195d79 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -18,6 +18,7 @@
 , mpg123Support ? true, mpg123
 , aacSupport ? true, faad2
 , pulseaudioSupport ? true, pulseaudio
+, jackSupport ? true, jack2
 , icuSupport ? true, icu
 }:
 
@@ -57,6 +58,7 @@ in stdenv.mkDerivation rec {
     ++ opt aacSupport faad2
     ++ opt zipSupport zziplib
     ++ opt pulseaudioSupport pulseaudio
+    ++ opt jackSupport jack2
     ++ opt icuSupport icu;
 
   configureFlags =
@@ -80,6 +82,7 @@ in stdenv.mkDerivation rec {
       (mkFlag mpg123Support "mpg123")
       (mkFlag aacSupport "aac")
       (mkFlag pulseaudioSupport "pulse")
+      (mkFlag jackSupport "jack")
       (mkFlag stdenv.isDarwin "osx")
       (mkFlag icuSupport "icu")
       "--enable-debug"
