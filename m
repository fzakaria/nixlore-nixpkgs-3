From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] added renoise, made some changes
Date: Fri, 12 Jun 2015 13:14:30 +0000
Message-ID: <8309.patch.ad388e8141e2@nixpkgs.nixlore.dev>
In-Reply-To: <8309@nixpkgs.nixlore.dev>
References: <8309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8309/commits/ad388e8141e2f80d2ce0cf5c18dba9d15936f3c0
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 77 +++++++++++++++++++++
 pkgs/games/the-infinite-black/default.nix   | 11 ++-
 pkgs/top-level/all-packages.nix             |  2 +
 3 files changed, 84 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/applications/audio/renoise/default.nix

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
new file mode 100644
index 000000000000..1de375f2812c
--- /dev/null
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -0,0 +1,77 @@
+{ stdenv, lib, requireFile, demo, fetchurl, libX11, libXext, libXcursor, libXrandr, alsaLib, ... }:
+
+let
+  unlines = strs: lib.concatStrings ((map (x: x + "\n")) strs);
+
+  renoise =
+    stdenv.mkDerivation {
+      name = "renoise";
+
+      phases = "unpackPhase installPhase";
+
+      src =
+        if builtins.currentSystem == "x86_64-linux" then
+          if demo then
+            fetchurl {
+              url = "http://files.renoise.com/demo/Renoise_3_0_1_Demo_x86_64.tar.bz2";
+              sha256 = "1q7f94wz2dbz659kpp53a3n1qyndsk0pkb29lxdff4pc3ddqwykg";
+            }
+          else
+            requireFile {
+              url = "http://backstage.renoise.com/frontend/app/index.html#/login";
+              name = "rns_3_0_1_linux_x86_64.tar.gz";
+              sha256 = "0n23m0f3pkwgicgvvg4hr7wa1jdk0py91fndda5986ri0km4j6af";
+            }
+        else throw "haven't written this for systems besides 64-bit linux";
+
+      unpackPhase = ''
+        tar -xf $src
+      '';
+
+      installPhase = ''
+        cd ${if demo then "Renoise_3_0_1_Demo_x86_64" else ""}
+
+        mkdir -p $out/
+        cp -r ./Resources/* $out/
+        mkdir -p $out/lib/
+        mv $out/AudioPluginServer_x86_64 $out/lib/
+        cp renoise $out/renoise
+      '';
+    };
+  # fill the base derivation's resource directory up with 
+  # the necessary library files, patch the binary, and make a caller
+  # function in $out/bin
+  makeConfortable = { deriv, bin, resources }:
+    stdenv.mkDerivation rec {
+      inherit (deriv) name meta;
+
+      src = deriv;
+      phases = "installPhase";
+      libs = [libX11 libXext libXcursor libXrandr alsaLib];
+
+      inherit resources bin;
+
+      installPhase = ''
+        # copy source tree, fill up resources
+        mkdir -p $out
+        mkdir -p $out/$resources
+        ${unlines (map (lib: "ln -s ${lib}/lib/*.so* $out/$resources/") libs)}
+
+        ln -s ${stdenv.cc.cc}/lib/libstdc++.so.6 $out/$resources/
+
+        cp -r $src/* $out/
+        
+        # patching file
+        patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/$resources $out/$bin
+
+        # distributing executable
+        mkdir $out/bin
+        ln -s $out/$bin $out/bin/renoise
+      '';
+    };
+in
+  makeConfortable {
+    deriv = renoise;
+    bin = "renoise";
+    resources = "lib";
+  }
diff --git a/pkgs/games/the-infinite-black/default.nix b/pkgs/games/the-infinite-black/default.nix
index de71c2c6153a..24c06b9bc9c6 100644
--- a/pkgs/games/the-infinite-black/default.nix
+++ b/pkgs/games/the-infinite-black/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, unzip, mesa_glu, libX11, libXext, libXcursor, libXrandr, gcc, alsaLib}:
+{ stdenv, lib, fetchurl, unzip, mesa_glu, libX11, libXext, libXcursor, libXrandr, alsaLib, gcc}:
 
 let
   unlines = strs: lib.concatStrings ((map (x: x + "\n")) strs);
@@ -15,7 +15,7 @@ let
               url = "https://files.spellbook.com/download/tib-unity-linux.zip";
               sha256 = "0cahbbw5d4fg6wirsckcjfwbzgsfb7g1dxngw95ldcdakj7pj5la";
             }
-          else throw "incompatible system";
+          else throw "haven't written this for systems besides x86_64 linux";
 
       phases = "unpackPhase installPhase";
 
@@ -46,9 +46,7 @@ let
       inherit (deriv) name meta;
 
       src = deriv;
-
       phases = "installPhase";
-
       libs = [mesa_glu libX11 libXext libXcursor libXrandr alsaLib];
 
       inherit resources bin;
@@ -66,13 +64,14 @@ let
         # patching file
         patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) --set-rpath $out/$resources $out/$bin
 
+        # distributing executable
         mkdir $out/bin
-        ln -s $out/$bin $out/bin/
+        ln -s $out/$bin $out/bin/the-infinite-black
       '';
     };
 in
   makeConfortable { 
-    deriv = tib;
+    deriv = tib; 
     bin = "tib-unity-linux.x86_64";
     resources = "lib";
   }   
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index de6e769cc126..67bb38be3429 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12229,6 +12229,8 @@ let
     fltk = fltk13;
   };
 
+  renoise = callPackage ../applications/audio/renoise { demo = true; };
+
   rapcad = callPackage ../applications/graphics/rapcad {};
 
   rapidsvn = callPackage ../applications/version-management/rapidsvn { };
