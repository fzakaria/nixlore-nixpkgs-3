From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steamPackages.steam-udev: use archive and version from steamPackages.steam
Date: Thu, 27 Sep 2018 23:15:48 +0000
Message-ID: <47447.patch.7a3f36832807@nixpkgs.nixlore.dev>
In-Reply-To: <47447@nixpkgs.nixlore.dev>
References: <47447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47447/commits/7a3f36832807fc8e24c5fd82fbb34d2db1feb98f
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/steam-udev.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/steam/steam-udev.nix b/pkgs/games/steam/steam-udev.nix
index c7cabd7a7dab..80336b788e0d 100644
--- a/pkgs/games/steam/steam-udev.nix
+++ b/pkgs/games/steam/steam-udev.nix
@@ -1,13 +1,10 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, steamPackages }:
 
 stdenv.mkDerivation rec {
   name= "steam-udev-${version}";
-  version = "1.0.0.56";
+  version = lib.getVersion steamPackages.steam.name;
 
-  src = fetchurl {
-    url = "http://repo.steampowered.com/steam/pool/steam/s/steam/steam_${version}.tar.gz"; 
-    sha256 = "01jgp909biqf4rr56kb08jkl7g5xql6r2g4ch6lc71njgcsbn5fs";
-  };
+  src = steamPackages.steam.src;
  
   installPhase = ''
     install -d $out/lib/udev/rules.d
