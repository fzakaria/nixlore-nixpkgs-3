From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@higgsboson.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/69] cmus: enable aac support
Date: Fri, 24 Feb 2017 14:14:25 +0000
Message-ID: <23149.patch.861e72f14f4d@nixpkgs.nixlore.dev>
In-Reply-To: <23149@nixpkgs.nixlore.dev>
References: <23149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23149/commits/861e72f14f4db04fc180302c95f8c5f20a0c8692
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cmus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
index 39774a76334c..398bb7d84880 100644
--- a/pkgs/applications/audio/cmus/default.nix
+++ b/pkgs/applications/audio/cmus/default.nix
@@ -32,8 +32,8 @@
 , opusSupport ? true, opusfile ? null
 
 # can't make these work, something is broken
-#, aacSupport ? true, faac ? null
 #, mp4Support ? true, mp4v2 ? null
+, aacSupport ? true, faad2 ? null
 
 # not in nixpkgs
 #, vtxSupport ? true, libayemu ? null
@@ -85,7 +85,7 @@ let
     (mkFlag opusSupport   "CONFIG_OPUS=y"    opusfile)
 
     #(mkFlag mp4Support    "CONFIG_MP4=y"     mp4v2)
-    #(mkFlag aacSupport    "CONFIG_AAC=y"     faac)
+    (mkFlag aacSupport    "CONFIG_AAC=y"     faad2)
 
     #(mkFlag vtxSupport    "CONFIG_VTX=y"     libayemu)
   ];
