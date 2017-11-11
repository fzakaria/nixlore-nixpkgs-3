From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steam-chrootenv: add steamrt to LD_LIBRARY_PATH
Date: Sat, 11 Nov 2017 03:14:07 +0000
Message-ID: <31512.patch.ee2b55634831@nixpkgs.nixlore.dev>
In-Reply-To: <31512@nixpkgs.nixlore.dev>
References: <31512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31512/commits/ee2b5563483176655587551916723ea75b03effc
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 1cfbdefb0d9e..702c5c973808 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -87,6 +87,7 @@ in buildFHSUserEnv rec {
   profile = ''
     export STEAM_RUNTIME=/steamrt
     export TZDIR=/etc/zoneinfo
+    export LD_LIBRARY_PATH=$STEAM_RUNTIME/i386/lib/i386-linux-gnu:$STEAM_RUNTIME/i386/lib:$STEAM_RUNTIME/i386/usr/lib/i386-linux-gnu:$STEAM_RUNTIME/i386/usr/lib:$STEAM_RUNTIME/amd64/lib/x86_64-linux-gnu:$STEAM_RUNTIME/amd64/lib:$STEAM_RUNTIME/amd64/usr/lib/x86_64-linux-gnu:$STEAM_RUNTIME/amd64/usr/lib:$LD_LIBRARY_PATH
   '';
 
   runScript = "steam";
