From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Fix licenses and add platforms metadata for wqy-*.
Date: Sat, 08 Feb 2014 22:01:31 +0000
Message-ID: <1711.patch.eb295a62f212@nixpkgs.nixlore.dev>
In-Reply-To: <1711@nixpkgs.nixlore.dev>
References: <1711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1711/commits/eb295a62f21203e520f0017737b6288758c6c925
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/wqy-microhei/default.nix | 3 ++-
 pkgs/data/fonts/wqy-zenhei/default.nix   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/wqy-microhei/default.nix b/pkgs/data/fonts/wqy-microhei/default.nix
index 506dd895d6a6..065bb4bc828f 100644
--- a/pkgs/data/fonts/wqy-microhei/default.nix
+++ b/pkgs/data/fonts/wqy-microhei/default.nix
@@ -13,8 +13,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A (mainly) Chinese Unicode font";
     homepage = "http://wenq.org";
-    license = "gplv2"; # with font embedding exceptions
+    license = stdenv.lib.licenses.asl20;
     maintainers = stdenv.lib.maintainers.pkmx;
+    platforms = stdenv.lib.platforms.all;
   };
 }
 
diff --git a/pkgs/data/fonts/wqy-zenhei/default.nix b/pkgs/data/fonts/wqy-zenhei/default.nix
index e317b863db3a..d42665c69cca 100644
--- a/pkgs/data/fonts/wqy-zenhei/default.nix
+++ b/pkgs/data/fonts/wqy-zenhei/default.nix
@@ -20,8 +20,9 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A (mainly) Chinese Unicode font";
     homepage = "http://wenq.org";
-    license = "gplv2"; # with font embedding exceptions
+    license = stdenv.lib.licenses.gpl2; # with font embedding exceptions
     maintainers = stdenv.lib.maintainers.pkmx;
+    platforms = stdenv.lib.platforms.all;
   };
 }
 
