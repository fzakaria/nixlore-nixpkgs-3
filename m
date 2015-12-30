From: "Anders Papitto" <anderspapitto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: use libstdc++ from host, not steam runtime
Date: Wed, 30 Dec 2015 06:27:32 +0000
Message-ID: <12029.patch.2376bf9e1566@nixpkgs.nixlore.dev>
In-Reply-To: <12029@nixpkgs.nixlore.dev>
References: <12029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12029/commits/2376bf9e1566264823d798c88df858f5b9d0be07
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index fc0e70e43549..db7938aded67 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -57,6 +57,7 @@ buildFHSUserEnv {
 
   profile = ''
     export STEAM_RUNTIME=/steamrt
+    export LD_PRELOAD='/lib32/libstdc++.so.6'
   '';
 
   runScript = "steam";
