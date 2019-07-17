From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: Make steam optional
Date: Wed, 17 Jul 2019 18:32:59 +0000
Message-ID: <64995.patch.50f73e612786@nixpkgs.nixlore.dev>
In-Reply-To: <64995@nixpkgs.nixlore.dev>
References: <64995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64995/commits/50f73e61278601d71f6e6ca4042b5c9e1dbb1a46
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/lutris/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 5a74bd931c0b..23168a07d086 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -1,5 +1,7 @@
 { stdenv, pkgs, buildFHSUserEnv, makeDesktopItem, fetchFromGitHub
-, wrapGAppsHook, python3Packages }:
+, wrapGAppsHook, python3Packages
+, steam ? pkgs.steam
+}:
 
 let
   qt5Deps = with pkgs; with qt5; [ qtbase qtmultimedia ];
@@ -93,9 +95,6 @@ let
     # Snes9x
     epoxy minizip
 
-    # Steam
-    steam
-
     # Vice
     bison flex
 
@@ -107,7 +106,8 @@ let
 
     # ZDOOM
     soundfont-fluid bzip2 game-music-emu
-  ] ++ qt5Deps
+  ] ++ (if isNull steam then [] else [steam])
+    ++ qt5Deps
     ++ gnome3Deps
     ++ python3Deps
     ++ xorgDeps
