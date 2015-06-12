From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] added the-infinite-black
Date: Fri, 12 Jun 2015 13:14:25 +0000
Message-ID: <8309.patch.45b0304e66ef@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/45b0304e66ef023417721751d4e1433197baa143
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/the-infinite-black/default.nix     | 77 +++++++++++++++++++
 .../the-infinite-black/makeConfortable.nix    | 36 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 115 insertions(+)
 create mode 100644 pkgs/games/the-infinite-black/default.nix
 create mode 100644 pkgs/games/the-infinite-black/makeConfortable.nix

diff --git a/pkgs/games/the-infinite-black/default.nix b/pkgs/games/the-infinite-black/default.nix
new file mode 100644
index 000000000000..520281dd80c1
--- /dev/null
+++ b/pkgs/games/the-infinite-black/default.nix
@@ -0,0 +1,77 @@
+{ stdenv, lib, fetchurl, unzip, mesa_glu, libX11, libXext, libXcursor, libXrandr, gcc, alsaLib}:
+
+let
+  unlines = strs: lib.concatStrings ((map (x: x + "\n")) strs);
+
+  # the basic extracted binary file and game data 
+  tib = 
+    stdenv.mkDerivation rec {
+      name = "the-infinite-black";
+
+      src = 
+        if stdenv.system == "x86_64-linux"
+          then
+            fetchurl {
+              url = "https://files.spellbook.com/download/tib-unity-linux.zip";
+              sha256 = "0cahbbw5d4fg6wirsckcjfwbzgsfb7g1dxngw95ldcdakj7pj5la";
+            }
+          else throw "incompatible system";
+
+      phases = "unpackPhase installPhase";
+
+      unpackPhase = ''
+        unzip $src
+      '';
+
+      installPhase = ''
+        mkdir -p $out/lib/
+        cp -r tib-unity-linux_Data $out/
+        cp ./tib-unity-linux.x86_64 $out/
+      '';
+
+      buildInputs = [unzip];
+
+      meta =
+        { 
+          description = "Interesting, free (as in free beer) and very active space-based MMO.";
+        };
+    };
+
+  # fills the base derivation's resource directory up with 
+  # the necessary library files, patch the binary, and make a caller
+  # function in $out/bin
+  makeConfortable = { deriv, bin, resources }:
+    stdenv.mkDerivation rec {
+      inherit (deriv) name meta;
+
+      src = deriv;
+
+      phases = "installPhase";
+
+      libs = [mesa_glu libX11 libXext libXcursor libXrandr alsaLib];
+
+      inherit resources bin;
+
+      installPhase = ''
+        # copy source tree, fill up resources
+        mkdir -p $out
+        mkdir -p $out/$resources
+        ${unlines (map (lib: "ln -s ${lib}/lib/*.so* $out/$resources/") libs)}
+
+        ln -s /nix/store/2q4nir7g03b7qidk9m2r9wcq3ga1fv65-gcc-4.8.4/lib64/libstdc++.so.6 $out/$resources/libstdc++.so.6 #FIXME: figure this shit out
+
+        cp -r $src/* $out/
+        
+        # patching file
+        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/$resources $out/$bin
+
+        mkdir $out/bin
+        ln -s $out/$bin $out/bin/
+      '';
+    };
+in
+  makeConfortable { 
+      deriv = tib;
+      bin = "tib-unity-linux.x86_64";
+      resources = "lib";
+  }   
diff --git a/pkgs/games/the-infinite-black/makeConfortable.nix b/pkgs/games/the-infinite-black/makeConfortable.nix
new file mode 100644
index 000000000000..c07d855989ec
--- /dev/null
+++ b/pkgs/games/the-infinite-black/makeConfortable.nix
@@ -0,0 +1,36 @@
+{ pkgs ? import <nixpkgs> {}, ... }:
+{deriv, bin, resources}:
+
+with pkgs.stdenv.lib;
+
+let
+
+  newDeriv = {stdenv, mesa_glu, libX11, libXext, libXcursor, libXrandr, gcc, alsaLib}:
+    stdenv.mkDerivation rec {
+      inherit (deriv) name;
+
+      src = deriv;
+
+      phases = "installPhase";
+
+      libs = [mesa_glu libX11 libXext libXcursor libXrandr alsaLib];
+
+      inherit resources bin;
+
+      installPhase = ''
+        # copy source tree, fill up resources
+        mkdir -p $out
+        mkdir -p $out/$resources
+        ${unlines (map (lib: "ln -s ${lib}/lib/*.so* $out/$resources/") libs)}
+
+        ln -s /nix/store/2q4nir7g03b7qidk9m2r9wcq3ga1fv65-gcc-4.8.4/lib64/libstdc++.so.6 $out/$resources/libstdc++.so.6 #FIXME: figure this shit out
+
+        cp -r $src/* $out/
+        
+        # patching file
+        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/$resources $out/$bin
+
+      '';
+    };
+in
+  pkgs.callPackage newDeriv {}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22ff26e098ed..de6e769cc126 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13454,6 +13454,8 @@ let
   };
 
   tbe = callPackage ../games/the-butterfly-effect { };
+  
+  the-infinite-black = callPackage ../games/the-infinite-black { };
 
   teetertorture = callPackage ../games/teetertorture { };
 
