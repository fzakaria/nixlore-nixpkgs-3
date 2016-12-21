From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flashplayer: add debug version
Date: Wed, 21 Dec 2016 14:19:39 +0000
Message-ID: <21337.patch.0615af0dca5c@nixpkgs.nixlore.dev>
In-Reply-To: <21337@nixpkgs.nixlore.dev>
References: <21337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21337/commits/0615af0dca5cf3c1add583923f8e1eeed1ba39c0
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mozilla-plugins/flashplayer/default.nix   | 19 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer/default.nix
index 27b9063a343b..d199ea3ece3d 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/flashplayer/default.nix
@@ -44,6 +44,7 @@
 , pixman
 , zlib
 , unzip
+, debug ? false
 
 /* you have to add ~/mm.cfg :
 
@@ -75,12 +76,22 @@ stdenv.mkDerivation rec {
   version = "24.0.0.186";
 
   src = fetchurl {
-    url = "  https://fpdownload.adobe.com/get/flashplayer/pdc/${version}/flash_player_npapi_linux.${arch}.tar.gz";
+    url =
+      if debug then
+        "https://fpdownload.macromedia.com/pub/flashplayer/updaters/24/flash_player_npapi_linux_debug.${arch}.tar.gz"
+      else
+        "https://fpdownload.adobe.com/get/flashplayer/pdc/${version}/flash_player_npapi_linux.${arch}.tar.gz";
     sha256 =
-      if arch == "x86_64" then
-        "0qs6hx31p1q2zqsr8jcf7niwsp6nncpqs3igb6l9f9fi0a8va8f7"
+      if debug then
+        if arch == "x86_64" then
+          "0i7c861n42vb2zd9hnp26lxjakkv0fxp53smcwzc9xhdbjr14ail"
+        else
+          "0gj59iinh8gbjm5bn24qi3niyvi8x6byyc1sa6qvqkvjwh1ckdi3"
       else
-        "1zcinq7629bgbashx25krby8r91sag2v8382q620951iiww06n1v";
+        if arch == "x86_64" then
+          "0qs6hx31p1q2zqsr8jcf7niwsp6nncpqs3igb6l9f9fi0a8va8f7"
+        else
+          "1zcinq7629bgbashx25krby8r91sag2v8382q620951iiww06n1v";
   };
 
   nativeBuildInputs = [ unzip ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5457df1a0c93..39eafdfa2f66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13132,6 +13132,7 @@ in
   flac = callPackage ../applications/audio/flac { };
 
   flashplayer = callPackage ../applications/networking/browsers/mozilla-plugins/flashplayer {
+      debug = config.flashplayer.debug or false;
   };
 
   flashplayer_11 = callPackage ../applications/networking/browsers/mozilla-plugins/flashplayer-11 {
