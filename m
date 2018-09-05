From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-artwork: Keeps new wallpaper compatible with old path.
Date: Wed, 05 Sep 2018 00:29:52 +0000
Message-ID: <46074.patch.daa338c2fbb8@nixpkgs.nixlore.dev>
In-Reply-To: <46074@nixpkgs.nixlore.dev>
References: <46074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46074/commits/daa338c2fbb835748df1b85c4317938ce7f22e51
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See:

 * https://github.com/NixOS/nixpkgs/commit/bc5b26b4ab6ddaf8e08acfa7d06a054ddac43358#commitcomment-30385181
---
 pkgs/data/misc/nixos-artwork/wallpapers.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index 648b4f1dd960..9d237c6bff2d 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl }:
 
 let
-  mkNixBackground = { name, src, description }:
+  mkNixBackground = { name, src, description, installPhase ? "" }:
 
     stdenv.mkDerivation {
       inherit name src;
@@ -11,6 +11,7 @@ let
       installPhase = ''
         mkdir -p $out/share/artwork/gnome
         ln -s $src $out/share/artwork/gnome/${src.name}
+        ${installPhase}
       '';
 
       meta = with stdenv.lib; {
@@ -70,6 +71,10 @@ rec {
       url = https://raw.githubusercontent.com/NixOS/nixos-artwork/783c38b22de09f6ee33aacc817470a4513392d83/wallpapers/nix-wallpaper-simple-dark-gray_bottom.png;
       sha256 = "13hi4jwp5ga06dpdw5l03b4znwn58fdjlkqjkg824isqsxzv6k15";
     };
+    # Keeps this compatible with `Gnome_Dark.png`.
+    installPhase = ''
+      ln -s $out/share/artwork/gnome/nix-wallpaper-simple-dark-gray_bottom.png $out/share/artwork/gnome/Gnome_Dark.png
+    '';
   };
 
   simple-light-gray = mkNixBackground {
