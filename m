From: "Svein Ove Aas" <sveina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckan: Add curl to runtime libraries
Date: Fri, 06 May 2016 16:58:58 +0000
Message-ID: <15278.patch.3d8f9a6937be@nixpkgs.nixlore.dev>
In-Reply-To: <15278@nixpkgs.nixlore.dev>
References: <15278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15278/commits/3d8f9a6937be5295aa3cba714c807f75b748bd93
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ckan/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/ckan/default.nix b/pkgs/games/ckan/default.nix
index 1465a65a2bd9..1d151b66920a 100644
--- a/pkgs/games/ckan/default.nix
+++ b/pkgs/games/ckan/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, makeWrapper, perl, mono, gtk }:
+{ stdenv, fetchFromGitHub, makeWrapper, perl, mono, gtk, curl }:
 
 stdenv.mkDerivation rec {
   name = "ckan-${version}";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
     sha256 = "0lfvl8w09lakz35szp5grfvhq8xx486f5igvj1m6azsql4n929lg";
   };
 
-  buildInputs = [ makeWrapper perl mono gtk ];
+  buildInputs = [ makeWrapper perl mono ];
 
   postPatch = ''
     substituteInPlace bin/build \
@@ -22,13 +22,15 @@ stdenv.mkDerivation rec {
   doCheck = false;
   checkTarget = "test";
 
+  libraries = stdenv.lib.makeLibraryPath [ gtk curl ];
+
   installPhase = ''
     mkdir -p $out/bin
     for exe in *.exe; do
       install -m 0644 $exe $out/bin
       makeWrapper ${mono}/bin/mono $out/bin/$(basename $exe .exe) \
         --add-flags $out/bin/$exe \
-        --set LD_LIBRARY_PATH ${gtk.out}/lib
+        --set LD_LIBRARY_PATH $libraries
     done
   '';
 
