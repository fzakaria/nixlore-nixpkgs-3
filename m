From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] galaxis: nitpicks
Date: Sun, 28 May 2017 15:15:02 +0000
Message-ID: <26185.patch.d99335038410@nixpkgs.nixlore.dev>
In-Reply-To: <26185@nixpkgs.nixlore.dev>
References: <26185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26185/commits/d99335038410b2cab9c83998e6635db4d58657fc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/galaxis/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/galaxis/default.nix b/pkgs/games/galaxis/default.nix
index bbeb055dc51a..c0799e8fdf4c 100644
--- a/pkgs/games/galaxis/default.nix
+++ b/pkgs/games/galaxis/default.nix
@@ -11,8 +11,7 @@ stdenv.mkDerivation rec{
     sha256 = "1dsypk5brfbc399pg4fk9myyh5yyln0ljl1aiqkypws8h4nsdphl";
   };
 
-  buildInputs =
-  [ ncurses xmlto ];
+  buildInputs = [ ncurses xmlto ];
 
   patchPhase = ''
     sed -i\
@@ -23,7 +22,7 @@ stdenv.mkDerivation rec{
 
   dontConfigure = true;
 
-  makeFlags = [ "CC=cc" "DESTDIR=$(out)" ];
+  makeFlags = [ "DESTDIR=$(out)" ];
 
   meta = {
     description = "Rescue lifeboats lost in interstellar space";
