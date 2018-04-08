From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] steam: don't add zoneinfo manually
Date: Sun, 08 Apr 2018 01:05:03 +0000
Message-ID: <38586.patch.0de6bdaef3fe@nixpkgs.nixlore.dev>
In-Reply-To: <38586@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586/commits/0de6bdaef3fe2cd56e0a2cbd62cc4c41f633864d
X-GitHub-Login: baroncharlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have this done for FHS environments in general.

(cherry picked from commit 8332b7aef91fc390c2a82deacc857044f29a6935)
---
 pkgs/games/steam/chrootenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index e896c74ca357..d0ee50760a56 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -177,7 +177,7 @@ in buildFHSUserEnv rec {
   '';
 
   profile = ''
-    export STEAM_RUNTIME=${if nativeOnly then "0" else "/steamrt"}
+    export STEAM_RUNTIME=/steamrt
   '';
 
   runScript = writeScript "steam-wrapper.sh" ''
