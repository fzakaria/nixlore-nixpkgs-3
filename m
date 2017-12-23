From: "Joe Doyle" <joethedoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fixup csfml package per @vbgl's suggestions
Date: Sat, 23 Dec 2017 03:33:57 +0000
Message-ID: <33000.patch.2172d678c5d1@nixpkgs.nixlore.dev>
In-Reply-To: <33000@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000/commits/2172d678c5d19858ae6da9319e1ce98e82a3c254
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                          |  1 +
 pkgs/development/libraries/csfml/default.nix | 11 ++++-------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index eac6a7059ad8..5a34663e56d4 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -323,6 +323,7 @@
   joko = "Ioannis Koutras <ioannis.koutras@gmail.com>";
   jonafato = "Jon Banafato <jon@jonafato.com>";
   joncojonathan = "Jonathan Haddock <joncojonathan@gmail.com>";
+  jpdoyle = "Joe Doyle <joethedoyle@gmail.com>";
   jpierre03 = "Jean-Pierre PRUNARET <nix@prunetwork.fr>";
   jpotier = "Martin Potier <jpo.contributes.to.nixos@marvid.fr>";
   jraygauthier = "Raymond Gauthier <jraygauthier@gmail.com>";
diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
index 1c91a4828957..115b397ba830 100644
--- a/pkgs/development/libraries/csfml/default.nix
+++ b/pkgs/development/libraries/csfml/default.nix
@@ -7,14 +7,11 @@ in
 stdenv.mkDerivation rec {
   name = "csfml-${version}";
   src = fetchurl {
-    url = "https://github.com/SFML/CSFML/archive/${version}.tar.gz";
-    sha256 = "4e3d9a03afafbd3a507c39457a7619b68616ec79e870b975e09665e924f9c4c6";
+    url = "https://github.com/SFML/CSFML/archive/b5facb85d13bff451a5fd2d088a97472a685576c.tar.gz";
+    sha256 = "22c1fc871b278d96eec3d7d4fa1d49fb06d401689cabe678d51dc5b6be3b9205";
   };
-  #preInstall = "echo 'SFML dir:' '${sfml}'";
   buildInputs = [ cmake sfml ];
-  cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/"
-                 "-DSFML_INSTALL_PKGCONFIG_FILES=yes"
-                 ];
+  cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/" ];
   meta = with stdenv.lib; {
     homepage = http://www.sfml-dev.org/;
     description = "Simple and fast multimedia library";
@@ -24,7 +21,7 @@ stdenv.mkDerivation rec {
       It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
     '';
     license = licenses.zlib;
-    maintainers = [ maintainers.astsmtl ];
+    maintainers = [ maintainers.jpdoyle ];
     platforms = platforms.linux;
   };
 }
