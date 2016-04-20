From: "Micxjo Funkcio" <micxjo@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeciv: 2.5.0 -> 2.5.3
Date: Wed, 20 Apr 2016 05:08:06 +0000
Message-ID: <14841.patch.5f3d24bc9220@nixpkgs.nixlore.dev>
In-Reply-To: <14841@nixpkgs.nixlore.dev>
References: <14841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14841/commits/5f3d24bc9220b9e9d3d5988de6c27f8e9d871fe8
X-GitHub-Login: micxjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/freeciv/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
index 4d7bc4eb4a67..af785d0e4a9e 100644
--- a/pkgs/games/freeciv/default.nix
+++ b/pkgs/games/freeciv/default.nix
@@ -10,16 +10,14 @@ let
   gtkName = if gtkClient then "-gtk" else "";
 
   name = "freeciv";
-  version = "2.5.0";
+  version = "2.5.3";
 in
 stdenv.mkDerivation {
   name = "${name}${sdlName}${gtkName}-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/freeciv/${name}-${version}.tar.bz2";
-    sha256 = "bd9f7523ea79b8d2806d0c1844a9f48506ccd18276330580319913c43051210b";
-    # sha1 = "477b60e02606e47b31a019b065353c1a6da6c305";
-    # md5 = "8a61ecd986853200326711446c573f1b";
+    sha256 = "0p40bpkhbldsnlqdvfn3qd2vzadxfrfsf1r57x1akwabqs0h62s8";
   };
 
   nativeBuildInputs = [ pkgconfig ];
