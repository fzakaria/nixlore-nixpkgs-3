From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cutemaze: support darwin
Date: Wed, 13 Dec 2017 21:04:12 +0000
Message-ID: <32646.patch.1cfad78781db@nixpkgs.nixlore.dev>
In-Reply-To: <32646@nixpkgs.nixlore.dev>
References: <32646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32646/commits/1cfad78781dbf7dd3e67a9c1fbbe8f5bfa16bab4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cutemaze/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/cutemaze/default.nix b/pkgs/games/cutemaze/default.nix
index f63cbef83d23..19fcbb2443d2 100644
--- a/pkgs/games/cutemaze/default.nix
+++ b/pkgs/games/cutemaze/default.nix
@@ -13,12 +13,16 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ qtsvg ];
 
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+    mkdir -p $out/Applications
+    mv CuteMaze.app $out/Applications
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://gottcode.org/cutemaze/;
     description = "Simple, top-down game in which mazes are randomly generated";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dotlambda ];
-    # TODO: add darwin once tested
-    platforms = with platforms; linux;
+    platforms = platforms.unix;
   };
 }
