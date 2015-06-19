From: "Magnetic Duck" <zenmags@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added renoise
Date: Fri, 19 Jun 2015 09:25:36 +0000
Message-ID: <8402.patch.3ff21612c989@nixpkgs.nixlore.dev>
In-Reply-To: <8402@nixpkgs.nixlore.dev>
References: <8402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8402/commits/3ff21612c98943b0c6c23ea60d2219e2c8ca3ffc
X-GitHub-Login: cgadski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 84 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/applications/audio/renoise/default.nix

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
new file mode 100644
index 000000000000..5b2bfe898b1d
--- /dev/null
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -0,0 +1,84 @@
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
+        cd ${if demo then "Renoise_3_0_1_Demo_x86_64" else "rns_3_0_1_linux_x86_64"}
+
+        mkdir -p $out/
+        cp -r ./Resources/* $out/
+        mkdir -p $out/lib/
+        mv $out/AudioPluginServer_x86_64 $out/lib/
+        cp renoise $out/renoise
+      '';
+
+      meta = {
+        description = "modern tracker-based DAW";
+        homepage = http://www.renoise.com/;
+        license = stdenv.lib.licenses.unfree;
+      };
+    };
+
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e2dd6ad2206..0f355f67b382 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12260,6 +12260,10 @@ let
     fltk = fltk13;
   };
 
+  renoise = callPackage ../applications/audio/renoise {
+    demo = true;
+  };
+
   rapcad = callPackage ../applications/graphics/rapcad {};
 
   rapidsvn = callPackage ../applications/version-management/rapidsvn { };
