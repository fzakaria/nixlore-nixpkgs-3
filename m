From: "third3ye" <tredje0ye@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] The folder $url/steam/archive seems to be empty...
Date: Fri, 20 Jun 2014 01:54:28 +0000
Message-ID: <3024.patch.e5bf7af90a45@nixpkgs.nixlore.dev>
In-Reply-To: <3024@nixpkgs.nixlore.dev>
References: <3024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3024/commits/e5bf7af90a457035f70217f15b3129571c1f55da
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the URLs to the packages over to the steam folder inside <code>pool/steam/s/steam</code>. If the archive folder has been repopulated the next 24hrs ignore this.
---
 pkgs/games/steam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
index 80be4ec85957..51149d4f2607 100644
--- a/pkgs/games/steam/default.nix
+++ b/pkgs/games/steam/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   name = "steam-${version}";
 
   src = fetchurl {
-    url = "http://repo.steampowered.com/steam/archive/precise/steam-launcher_${version}_all.deb";
+    url = "http://repo.steampowered.com/steam/pool/steam/s/steam/steam-launcher_${version}_all.deb";
     sha256 = "1z1cnlr2qw2ndnqsfwjck9617m2p0f3p9q9409vczj909h2a9wyk";
   };
 
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
 stdenv.mkDerivation {
   name = "steam-1.0.0.42";
   src = fetchurl {
-    url = http://repo.steampowered.com/steam/archive/precise/steam-launcher_1.0.0.42_all.deb;
+    url = http://repo.steampowered.com/steam/pool/steam/s/steam/steam-launcher_1.0.0.42_all.deb;
     sha256 = "1jyvk0h1z78sdpvl4hs1kdvr6z2kwamf09vjgjx1f6j04kgqrfbw";
   };
   buildInputs = [ dpkg ];
