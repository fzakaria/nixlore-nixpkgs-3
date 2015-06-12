From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] fixed things
Date: Fri, 12 Jun 2015 13:14:26 +0000
Message-ID: <8309.patch.170a94e50d84@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/170a94e50d841e892c9b59f2df3822dcb7ce9478
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-infinite-black/default.nix     |  2 +-
 .../the-infinite-black/makeConfortable.nix    | 36 -------------------
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/games/the-infinite-black/makeConfortable.nix

diff --git a/pkgs/games/the-infinite-black/default.nix b/pkgs/games/the-infinite-black/default.nix
index 520281dd80c1..84855d9fad7e 100644
--- a/pkgs/games/the-infinite-black/default.nix
+++ b/pkgs/games/the-infinite-black/default.nix
@@ -58,7 +58,7 @@ let
         mkdir -p $out/$resources
         ${unlines (map (lib: "ln -s ${lib}/lib/*.so* $out/$resources/") libs)}
 
-        ln -s /nix/store/2q4nir7g03b7qidk9m2r9wcq3ga1fv65-gcc-4.8.4/lib64/libstdc++.so.6 $out/$resources/libstdc++.so.6 #FIXME: figure this shit out
+        ln -s ${gcc.cc}/lib/libstdc++.so.6 $out/$resources/
 
         cp -r $src/* $out/
         
diff --git a/pkgs/games/the-infinite-black/makeConfortable.nix b/pkgs/games/the-infinite-black/makeConfortable.nix
deleted file mode 100644
index c07d855989ec..000000000000
--- a/pkgs/games/the-infinite-black/makeConfortable.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ pkgs ? import <nixpkgs> {}, ... }:
-{deriv, bin, resources}:
-
-with pkgs.stdenv.lib;
-
-let
-
-  newDeriv = {stdenv, mesa_glu, libX11, libXext, libXcursor, libXrandr, gcc, alsaLib}:
-    stdenv.mkDerivation rec {
-      inherit (deriv) name;
-
-      src = deriv;
-
-      phases = "installPhase";
-
-      libs = [mesa_glu libX11 libXext libXcursor libXrandr alsaLib];
-
-      inherit resources bin;
-
-      installPhase = ''
-        # copy source tree, fill up resources
-        mkdir -p $out
-        mkdir -p $out/$resources
-        ${unlines (map (lib: "ln -s ${lib}/lib/*.so* $out/$resources/") libs)}
-
-        ln -s /nix/store/2q4nir7g03b7qidk9m2r9wcq3ga1fv65-gcc-4.8.4/lib64/libstdc++.so.6 $out/$resources/libstdc++.so.6 #FIXME: figure this shit out
-
-        cp -r $src/* $out/
-        
-        # patching file
-        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/$resources $out/$bin
-
-      '';
-    };
-in
-  pkgs.callPackage newDeriv {}
