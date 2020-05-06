From: "Sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix Inputs
Date: Wed, 06 May 2020 00:19:46 +0000
Message-ID: <87028.patch.331a734d5217@nixpkgs.nixlore.dev>
In-Reply-To: <87028@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028/commits/331a734d52176ffb552fe5570d656d9166648942
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yorick <yorickvanpelt@gmail.com>
---
 pkgs/games/nottetris2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
index c37911e59227..3a7694efc660 100644
--- a/pkgs/games/nottetris2/default.nix
+++ b/pkgs/games/nottetris2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, zip, love_0_7, lua, makeWrapper, makeDesktopItem }:
+{ stdenv, fetchFromGitHub, zip, love_0_7, makeWrapper, makeDesktopItem }:
 
 let
   pname = "nottetris2";
@@ -25,8 +25,8 @@ stdenv.mkDerivation {
     sha256 = "17iabh6rr8jim70n96rbhif4xq02g2kppscm8l339yqx6mhb64hs";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ lua love_0_7 zip ];
+  nativeBuildInputs = [ zip ];
+  buildInputs = [ love_0_7 makeWrapper ];
 
   phases = [ "unpackPhase" "installPhase" ];
 
