From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moon-buggy: cleaned up derivation, added maintainer
Date: Fri, 11 Aug 2017 16:13:45 +0000
Message-ID: <28165.patch.89e076584bb4@nixpkgs.nixlore.dev>
In-Reply-To: <28165@nixpkgs.nixlore.dev>
References: <28165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28165/commits/89e076584bb4e335967f77b7cbe18aced33567f2
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix               |  1 +
 pkgs/games/moon-buggy/default.nix | 25 +++++++++----------------
 2 files changed, 10 insertions(+), 16 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index fcfe2556043c..0f4e6fe22619 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -508,6 +508,7 @@
   ryanartecona = "Ryan Artecona <ryanartecona@gmail.com>";
   ryansydnor = "Ryan Sydnor <ryan.t.sydnor@gmail.com>";
   ryantm = "Ryan Mulligan <ryan@ryantm.com>";
+  rybern = "Ryan Bernstein <ryan.bernstein@columbia.edu>";
   rycee = "Robert Helgesson <robert@rycee.net>";
   ryneeverett = "Ryne Everett <ryneeverett@gmail.com>";
   rzetterberg = "Richard Zetterberg <richard.zetterberg@gmail.com>";
diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
index 51faf612dfce..4e6ae52f09c6 100644
--- a/pkgs/games/moon-buggy/default.nix
+++ b/pkgs/games/moon-buggy/default.nix
@@ -1,29 +1,22 @@
 {stdenv, fetchurl, ncurses}:
-let
-  s = 
-  rec {
-    baseName = "moon-buggy";
-    version = "1.0.51";
-    name = "${baseName}-${version}";
-    url = "http://m.seehuhn.de/programs/moon-buggy-1.0.51.tar.gz";
-    sha256 = "352dc16ccae4c66f1e87ab071e6a4ebeb94ff4e4f744ce1b12a769d02fe5d23f";
-  };
+stdenv.mkDerivation rec {
+  baseName = "moon-buggy";
+  version = "1.0.51";
+  name = "${baseName}-${version}";
+
   buildInputs = [
     ncurses
   ];
-in
-stdenv.mkDerivation {
-  inherit (s) name version;
-  inherit buildInputs;
+
   src = fetchurl {
-    inherit (s) url sha256;
+    url = "http://m.seehuhn.de/programs/moon-buggy-1.0.51.tar.gz";
+    sha256 = "352dc16ccae4c66f1e87ab071e6a4ebeb94ff4e4f744ce1b12a769d02fe5d23f";
   };
 
   meta = {
-    inherit (s) version;
     description = ''A simple character graphics game where you drive some kind of car across the moon's surface'';
     license = stdenv.lib.licenses.gpl2;
-    maintainers = [];
+    maintainers = [stdenv.lib.maintainers.rybern];
     platforms = stdenv.lib.platforms.linux;
     homepage = http://www.seehuhn.de/pages/moon-buggy;
   };
