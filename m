From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] - make the full version of World of Goo the default
Date: Wed, 17 Oct 2012 03:22:51 +0000
Message-ID: <159.patch.fe23e2b1c616@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159/commits/fe23e2b1c6169723715afc3b3ab500c8f254439e
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd17e14ae6be..e09faee38882 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8316,12 +8316,12 @@ let
     libpng = libpng12;
   };
 
-  worldofgoo = callPackage ../games/worldofgoo { };
-
-  worldofgoofull = callPackage ../games/worldofgoo {
-    demo = false;
+  worldofgoo_demo = callPackage ../games/worldofgoo {
+    demo = true;
   };
 
+  worldofgoo = callPackage ../games/worldofgoo { };
+
   xboard = builderDefsPackage (import ../games/xboard) {
     inherit (xlibs) libX11 xproto libXt libXaw libSM
       libICE libXmu libXext libXpm;
