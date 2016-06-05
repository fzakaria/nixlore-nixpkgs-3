From: "Nick Novitski" <nicknovitski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typespeed: fix darwin compatibility
Date: Sun, 05 Jun 2016 18:44:11 +0000
Message-ID: <16013.patch.487140e8ef6c@nixpkgs.nixlore.dev>
In-Reply-To: <16013@nixpkgs.nixlore.dev>
References: <16013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16013/commits/487140e8ef6cb044d3d252f23344f1a9ace668e3
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/typespeed/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/typespeed/default.nix b/pkgs/games/typespeed/default.nix
index 55ebcc699a3d..45067d963975 100644
--- a/pkgs/games/typespeed/default.nix
+++ b/pkgs/games/typespeed/default.nix
@@ -11,6 +11,7 @@ stdenv.mkDerivation {
   patches = [ ./typespeed-config-in-home.patch ];
 
   configureFlags = "--datadir=\${out}/share/";
+  makeFlags = ["CC=cc"];
 
   meta = with stdenv.lib; {
     description = "A curses based typing game";
