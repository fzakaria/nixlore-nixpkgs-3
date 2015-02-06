From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove old aliases of some packages
Date: Fri, 06 Feb 2015 00:11:46 +0000
Message-ID: <6187.patch.4b1a60b7b157@nixpkgs.nixlore.dev>
In-Reply-To: <6187@nixpkgs.nixlore.dev>
References: <6187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6187/commits/4b1a60b7b157f28685b5faee131dfd52552842d4
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36dd0f295b97..8c630ef430f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9619,7 +9619,6 @@ let
     stdenv = overrideCC stdenv gcc49;
     pulseSupport = config.pulseaudio or false;
   };
-  cmplayer = bomi;
 
   cmus = callPackage ../applications/audio/cmus { };
 
@@ -12166,14 +12165,6 @@ let
 
   steam = callPackage ../games/steam/chrootenv.nix { };
 
-  steamChrootEnv = steam.overrideDerivation (args: {
-    buildCommand = ''
-      ${args.buildCommand}
-      echo >&2 "'steamChrootEnv' is replaced with 'steam' now"
-      echo >&2 "You now need just to run 'steam' without root rights"
-    '';
-  });
-
   stuntrally = callPackage ../games/stuntrally { };
 
   superTux = callPackage ../games/super-tux { };
