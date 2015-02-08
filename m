From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] steamOriginal: rename to steam-original
Date: Sun, 08 Feb 2015 19:22:18 +0000
Message-ID: <6237.patch.fd99962abbcc@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/fd99962abbcc382faa26f37e4271110b6d77a747
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix  | 2 +-
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 7ebd07752920..685304564626 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -4,7 +4,7 @@ buildFHSUserEnv {
   name = "steam";
 
   targetPkgs = pkgs:
-    [ pkgs.steamOriginal
+    [ pkgs.steam-original
       pkgs.corefonts
       pkgs.curl
       pkgs.dbus
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37b5f45412b0..405e20783d41 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12153,7 +12153,7 @@ let
 
   stardust = callPackage ../games/stardust {};
 
-  steamOriginal = callPackage ../games/steam { };
+  steam-original = callPackage ../games/steam { };
 
   steam = callPackage ../games/steam/chrootenv.nix { };
 
