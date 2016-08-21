From: "Edd Baxter" <pieceredd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] crane-gps-watch: init at 20160308
Date: Sun, 21 Aug 2016 01:06:09 +0000
Message-ID: <17877.patch.c1cfd086fbf1@nixpkgs.nixlore.dev>
In-Reply-To: <17877@nixpkgs.nixlore.dev>
References: <17877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17877/commits/c1cfd086fbf1510551c7704a1c26bf6ed70614b2
X-GitHub-Login: AcouBass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                               |  1 +
 .../applications/misc/crane-gps-watch/default.nix | 15 +++++++++------
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 93d96c04a9a9..873d9655d9c6 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -12,6 +12,7 @@
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
   aboseley = "Adam Boseley <adam.boseley@gmail.com>";
   abuibrahim = "Ruslan Babayev <ruslan@babayev.com>";
+  AcouBass = "Edd Baxter <pieceredd@gmail.com>";
   adev = "Adrien Devresse <adev@adev.name>";
   Adjective-Object = "Maxwell Huang-Hobbs <mhuan13@gmail.com>";
   adnelson = "Allen Nelson <ithinkican@gmail.com>";
diff --git a/pkgs/applications/misc/crane-gps-watch/default.nix b/pkgs/applications/misc/crane-gps-watch/default.nix
index b07559162fbf..44edbd84db7f 100644
--- a/pkgs/applications/misc/crane-gps-watch/default.nix
+++ b/pkgs/applications/misc/crane-gps-watch/default.nix
@@ -1,7 +1,8 @@
-{ stdenv, fetchFromGitHub, libxml2 }:
+{ stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-  name = "crane-gps-watch";
+  name = "crane-gps-watch-${version}";
+  version = "20160308";
   src = fetchFromGitHub {
     owner = "mru00";
     repo = "crane_gps_watch";
@@ -9,9 +10,11 @@ stdenv.mkDerivation rec {
     sha256 = "0ji50yg85a114pdvw8k5jgfxq312frlxq67bazfaws9mkhnkpi9v";
   };
 
-meta = {
-  homepage = "https://www.github.com/mru00/crane_gps_watch";
-  description = "Crane GPS Watch client for Linux and Windows";
+meta = with stdenv.lib; {
+  inherit (src.meta) homepage;
+  description = "Crane GPS Watch client";
   license = stdenv.lib.licenses.gpl3;
+  maintainers = [ maintainers.AcouBass ];
+  platforms = platforms.linux;
   };
-}
\ No newline at end of file
+}
