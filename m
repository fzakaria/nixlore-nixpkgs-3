From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tibia: version 10.39
Date: Mon, 28 Apr 2014 19:35:56 +0000
Message-ID: <2439.patch.8c94b7245899@nixpkgs.nixlore.dev>
In-Reply-To: <2439@nixpkgs.nixlore.dev>
References: <2439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2439/commits/8c94b7245899eaf547d190107346bafa8dea8243
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/tibia/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/tibia/default.nix b/pkgs/games/tibia/default.nix
index 5cf451e9201a..a7ded1095268 100644
--- a/pkgs/games/tibia/default.nix
+++ b/pkgs/games/tibia/default.nix
@@ -3,11 +3,11 @@
 with stdenv.lib;
 assert stdenv.isi686;
 stdenv.mkDerivation {
-  name = "tibia-10.38";
+  name = "tibia-10.39";
 
   src = fetchurl {
-    url = http://static.tibia.com/download/tibia1038.tgz;
-    sha256 = "13mxsdh0p0bhdiv5p0hbfdx4a5ha2fv9p2yvn6250z9plfi9xq2h";
+    url = http://static.tibia.com/download/tibia1039.tgz;
+    sha256 = "0401sdg2b4jb6350z841f9xjipi37z4z82bc72rs0chgdp363n79";
   };
 
   shell = stdenv.shell;
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
 
     patchelf --set-interpreter ${glibc}/lib/ld-linux.so.2 \
              --set-rpath ${stdenv.gcc.gcc}/lib:${libX11}/lib:${mesa}/lib \
-             "$out/res/Tibia" || true
+             "$out/res/Tibia"
 
     # We've patchelf'd the files. The main ‘Tibia’ binary is a bit
     # dumb so it looks for ‘./Tibia.dat’. This requires us to be in
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "Top-down MMORPG set in a fantasy setting";
+    description = "Top-down MMORPG set in a fantasy world";
     homepage = "http://tibia.com";
     license = "unfree";
     maintainers = with stdenv.lib.maintainers; [ fuuzetsu ];
