From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freeciv: change the naming scheme to add build annotations before the version number.
Date: Sun, 02 Aug 2015 19:40:03 +0000
Message-ID: <9089.patch.d460e1b5c265@nixpkgs.nixlore.dev>
In-Reply-To: <9089@nixpkgs.nixlore.dev>
References: <9089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9089/commits/d460e1b5c26570d3e124ab9a5bd04764610cff6c
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freeciv/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
index 9c7b41abd879..1ad9685a5056 100644
--- a/pkgs/games/freeciv/default.nix
+++ b/pkgs/games/freeciv/default.nix
@@ -9,13 +9,14 @@ let
   sdlName = if sdlClient then "-sdl" else "";
   gtkName = if gtkClient then "-gtk" else "";
 
-  baseName = "freeciv-2.5.0";
+  name = "freeciv";
+  version = "2.5.0";
 in
 stdenv.mkDerivation {
-  name = baseName + sdlName + gtkName;
+  name = "${name}${sdlName}${gtkName}-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/freeciv/${baseName}.tar.bz2";
+    url = "mirror://sourceforge/freeciv/${name}-${version}.tar.bz2";
     sha256 = "bd9f7523ea79b8d2806d0c1844a9f48506ccd18276330580319913c43051210b";
     # sha1 = "477b60e02606e47b31a019b065353c1a6da6c305";
     # md5 = "8a61ecd986853200326711446c573f1b";
