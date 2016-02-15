From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] haskell-hans: drop obsolete patch
Date: Mon, 15 Feb 2016 12:19:01 +0000
Message-ID: <13005.patch.8c5e0cb7cb08@nixpkgs.nixlore.dev>
In-Reply-To: <13005@nixpkgs.nixlore.dev>
References: <13005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13005/commits/8c5e0cb7cb08ddfcad3592cfeccc2c23f880464e
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          |  3 ---
 .../patches/hans-disable-webserver.patch              | 11 -----------
 2 files changed, 14 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/hans-disable-webserver.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 33914203b2e6..6030ec11afd9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -765,9 +765,6 @@ self: super: {
   elm-server = markBroken super.elm-server;
   elm-yesod = markBroken super.elm-yesod;
 
-  # https://github.com/GaloisInc/HaNS/pull/8
-  hans = appendPatch super.hans ./patches/hans-disable-webserver.patch;
-
   # https://github.com/athanclark/sets/issues/2
   sets = dontCheck super.sets;
 
diff --git a/pkgs/development/haskell-modules/patches/hans-disable-webserver.patch b/pkgs/development/haskell-modules/patches/hans-disable-webserver.patch
deleted file mode 100644
index 14f7e51fdf2c..000000000000
--- a/pkgs/development/haskell-modules/patches/hans-disable-webserver.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -Naur hans-2.5.0.0/hans.cabal hans-2.5.0.1/hans.cabal
---- hans-2.5.0.0/hans.cabal     2015-08-06 14:48:45.453072822 +0300
-+++ hans-2.5.0.1/hans.cabal     2015-08-06 14:49:13.044391528 +0300
-@@ -30,6 +30,7 @@
-         description:    Build the example program
-
- flag web-server
-+        default:        False
-         description:    Build a simple web-server example
-
- flag word32-in-random
