From: "Thomas Lotze" <thomas@thomas-lotze.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] cmus: enable opus support (re #23051)
Date: Fri, 24 Feb 2017 23:13:20 +0000
Message-ID: <23158.patch.4689dd2a794e@nixpkgs.nixlore.dev>
In-Reply-To: <23158@nixpkgs.nixlore.dev>
References: <23158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23158/commits/4689dd2a794eae486ccca35600e5144cea6242bd
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opus support was enabled since it didn't work in the past; I found it to be
working when I gave it a try now.
---
 pkgs/applications/audio/cmus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
index bb2deb71ba20..39774a76334c 100644
--- a/pkgs/applications/audio/cmus/default.nix
+++ b/pkgs/applications/audio/cmus/default.nix
@@ -29,11 +29,11 @@
 , tremorSupport ? false, tremor ? null
 , vorbisSupport ? true, libvorbis ? null
 , wavpackSupport ? true, wavpack ? null
+, opusSupport ? true, opusfile ? null
 
 # can't make these work, something is broken
 #, aacSupport ? true, faac ? null
 #, mp4Support ? true, mp4v2 ? null
-#, opusSupport ? true, opusfile ? null
 
 # not in nixpkgs
 #, vtxSupport ? true, libayemu ? null
@@ -82,8 +82,8 @@ let
     (mkFlag tremorSupport  "CONFIG_TREMOR=y"  tremor)
     (mkFlag vorbisSupport  "CONFIG_VORBIS=y"  libvorbis)
     (mkFlag wavpackSupport "CONFIG_WAVPACK=y" wavpack)
+    (mkFlag opusSupport   "CONFIG_OPUS=y"    opusfile)
 
-    #(mkFlag opusSupport   "CONFIG_OPUS=y"    opusfile)
     #(mkFlag mp4Support    "CONFIG_MP4=y"     mp4v2)
     #(mkFlag aacSupport    "CONFIG_AAC=y"     faac)
 
