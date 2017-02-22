From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cmus: mp4 support
Date: Wed, 22 Feb 2017 23:40:35 +0000
Message-ID: <23092.patch.9d6ff15e71fd@nixpkgs.nixlore.dev>
In-Reply-To: <23092@nixpkgs.nixlore.dev>
References: <23092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23092/commits/9d6ff15e71fdabb10c7bd89612ebc1ca4970923f
X-GitHub-Login: tlotze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cmus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
index 398bb7d84880..2f3c2a28b30e 100644
--- a/pkgs/applications/audio/cmus/default.nix
+++ b/pkgs/applications/audio/cmus/default.nix
@@ -32,8 +32,8 @@
 , opusSupport ? true, opusfile ? null
 
 # can't make these work, something is broken
-#, mp4Support ? true, mp4v2 ? null
 , aacSupport ? true, faad2 ? null
+, mp4Support ? true, mp4v2 ? null
 
 # not in nixpkgs
 #, vtxSupport ? true, libayemu ? null
@@ -84,7 +84,7 @@ let
     (mkFlag wavpackSupport "CONFIG_WAVPACK=y" wavpack)
     (mkFlag opusSupport   "CONFIG_OPUS=y"    opusfile)
 
-    #(mkFlag mp4Support    "CONFIG_MP4=y"     mp4v2)
+    (mkFlag mp4Support    "CONFIG_MP4=y"     mp4v2)
     (mkFlag aacSupport    "CONFIG_AAC=y"     faad2)
 
     #(mkFlag vtxSupport    "CONFIG_VTX=y"     libayemu)
