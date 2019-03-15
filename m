From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibm-plex: 1.2.3 -> 1.3.0
Date: Fri, 15 Mar 2019 05:48:57 +0000
Message-ID: <57678.patch.eb55e512f151@nixpkgs.nixlore.dev>
In-Reply-To: <57678@nixpkgs.nixlore.dev>
References: <57678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57678/commits/eb55e512f151166208e9572ae14d2ea16838b0d9
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds Arabic support!

https://github.com/IBM/plex/releases/tag/v1.3.0
---
 pkgs/data/fonts/ibm-plex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/ibm-plex/default.nix b/pkgs/data/fonts/ibm-plex/default.nix
index 91ef3ca49a72..29dd5adbf5c3 100644
--- a/pkgs/data/fonts/ibm-plex/default.nix
+++ b/pkgs/data/fonts/ibm-plex/default.nix
@@ -1,15 +1,15 @@
 { lib, fetchzip }:
 
 let
-  version = "1.2.3";
+  version = "1.3.0";
 in fetchzip rec {
   name = "ibm-plex-${version}";
   url = "https://github.com/IBM/plex/releases/download/v${version}/OpenType.zip";
   postFetch = ''
     mkdir -p $out/share/fonts
-    unzip -j $downloadedFile \*.otf -d $out/share/fonts/opentype
+    unzip -j $downloadedFile "OpenType/*/*.otf" -d $out/share/fonts/opentype
   '';
-  sha256 = "16vmby2svr4q0lvsnrpxzmhkb6yv84x2jg6jccaj7x9vq56b4adg";
+  sha256 = "1xjvxyp7h1f7m82800m3q71hksddh25c9a9vnr3r070ppi19s5fc";
 
   meta = with lib; {
     description = "IBM Plex Typeface";
