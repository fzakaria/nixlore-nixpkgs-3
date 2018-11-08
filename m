From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] icon-naming-utils: add license
Date: Thu, 08 Nov 2018 20:06:42 +0000
Message-ID: <49937.patch.aeaf15dc68c3@nixpkgs.nixlore.dev>
In-Reply-To: <49937@nixpkgs.nixlore.dev>
References: <49937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49937/commits/aeaf15dc68c32349bf18667fe834def6deffcef9
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/icon-naming-utils/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/icon-naming-utils/default.nix b/pkgs/development/tools/misc/icon-naming-utils/default.nix
index 37bc73172da2..5fd0fe8be2f2 100644
--- a/pkgs/development/tools/misc/icon-naming-utils/default.nix
+++ b/pkgs/development/tools/misc/icon-naming-utils/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
     url = "http://tango.freedesktop.org/releases/${name}.tar.gz";
     sha256 = "071fj2jm5kydlz02ic5sylhmw6h2p3cgrm3gwdfabinqkqcv4jh4";
   };
-  
+
   buildInputs = [perl XMLSimple librsvg];
 
   postInstall =
@@ -20,5 +20,6 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = http://tango.freedesktop.org/Standard_Icon_Naming_Specification;
     platforms = with platforms; linux ++ darwin;
+    license = licenses.gpl2;
   };
 }
