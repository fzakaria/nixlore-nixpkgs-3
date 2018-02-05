From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] curl and sdl_mixer gone, and add git sha256
Date: Mon, 05 Feb 2018 12:51:00 +0000
Message-ID: <34623.patch.c1cec935af65@nixpkgs.nixlore.dev>
In-Reply-To: <34623@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623/commits/c1cec935af6507815d8544e4d6edf6009ca14064
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/assaultcube/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
index 3974158d802d..6a93477dcdc0 100644
--- a/pkgs/games/assaultcube/default.nix
+++ b/pkgs/games/assaultcube/default.nix
@@ -1,5 +1,5 @@
-{ fetchgit, stdenv, makeDesktopItem, curl, enet, openal, pkgconfig, libogg,
-  libvorbis, SDL, SDL_image, SDL_mixer, makeWrapper, zlib,
+{ fetchgit, stdenv, makeDesktopItem, enet, openal, pkgconfig, libogg,
+  libvorbis, SDL, SDL_image, makeWrapper, zlib,
   client ? true, server ? true }:
 
 with stdenv.lib;
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     url = "https://github.com/assaultcube/AC.git";
     rev = "9f537b0876a39d7686e773040469fbb1417de18b";
     branchName = "${branch}";
-    #sha256 = "";
+    sha256 = "1n9i0qi3gm04p0rd0ab83cnfn01v52a2416ibhi98j0jjlmf6ldf";
   };
 
   # ${branch} not accepted as a value ?
