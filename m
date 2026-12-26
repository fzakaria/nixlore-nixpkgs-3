From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] hedgewars: remove unused dependencies
Date: Sat, 26 Dec 2026 13:29:29 +0000
Message-ID: <607636.patch.3a64a84dca26@nixpkgs.nixlore.dev>
In-Reply-To: <607636@nixpkgs.nixlore.dev>
References: <607636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607636/commits/3a64a84dca269b8011d9fdec1b423356cc643071
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell's bytestring and binary are core dependencies and provided by
GHC. The attributes included here are actually `null`.
---
 pkgs/by-name/he/hedgewars/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/he/hedgewars/package.nix b/pkgs/by-name/he/hedgewars/package.nix
index 61f00c5dee5d..df9e56621db3 100644
--- a/pkgs/by-name/he/hedgewars/package.nix
+++ b/pkgs/by-name/he/hedgewars/package.nix
@@ -26,11 +26,8 @@ let
   ghc = haskell.packages.ghc94.ghcWithPackages (
     pkgs: with pkgs; [
       SHA
-      bytestring
       entropy
       hslogger
-      network
-      random
       regex-tdfa
       sandi
       utf8-string
@@ -75,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2_image
     lua5_1
     ffmpeg
-    libglut
     physfs
     qtbase
   ];
