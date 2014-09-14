From: "lostdj" <lostdj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Added UE4Demos: first test demo.
Date: Sun, 14 Sep 2014 18:03:34 +0000
Message-ID: <4082.patch.125a2c683d08@nixpkgs.nixlore.dev>
In-Reply-To: <4082@nixpkgs.nixlore.dev>
References: <4082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4082/commits/125a2c683d08a5def4316e262fd18d3aef615701
X-GitHub-Login: lostdj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ue4demos/default.nix | 68 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/games/ue4demos/default.nix

diff --git a/pkgs/games/ue4demos/default.nix b/pkgs/games/ue4demos/default.nix
new file mode 100644
index 000000000000..c25217b2fc8d
--- /dev/null
+++ b/pkgs/games/ue4demos/default.nix
@@ -0,0 +1,68 @@
+{ stdenv, fetchurl, unzip, patchelf, xlibs, openal
+/*
+, withTappyChicken ? false
+, withSwingNinja ? false
+, withCardGame ? false
+, withVehicleGame ? false
+, withShootherGame ? false
+, withStrategyGame ? false
+, withBlackJack ? false
+, withLandscapeMountains ? false
+, withMatineeDemo ? false
+, withElementalDemo ? false
+, withEffectsCaveDemo ? false
+, withRealisticRendering ? false
+, withReflectionsSubway ? false
+, withSciFiHallwayDemo ? false
+, withMobileTempleDemo ? false
+, withStylizedDemo ? false
+, withBlueprintExamplesDemo ? false
+*/
+}:
+
+assert stdenv.isLinux;
+
+let
+  buildDemo = { name, src }:
+    stdenv.mkDerivation rec {
+      inherit name src;
+
+      buildInputs = [ unzip patchelf ];
+
+      buildCommand =
+      ''
+        mkdir -p "$out"
+        cd $out
+        unzip $src
+
+        interpreter=$(echo ${stdenv.glibc}/lib/ld-linux*.so.2)
+        rpaths=${stdenv.gcc.gcc}/lib64:${xlibs.libXxf86vm}/lib:${openal}/lib
+        binary=$(find . -executable -type f)
+        patchelf \
+          --set-interpreter $interpreter \
+          --set-rpath $rpaths \
+          "$binary"
+
+        mkdir bin
+        cd bin
+        ln -s "$out/$binary" $(basename "$out/$binary")
+      '';
+
+      meta = {
+        description = "Unreal Engine 4 Linux demos";
+        homepage = https://wiki.unrealengine.com/Linux_Demos;
+        platforms = stdenv.lib.platforms.linux;
+        #license = stdenv.lib.licenses.unfree-redistributable;
+      };
+    };
+
+in {
+  stylized_demo = buildDemo rec {
+    name = "ue4demos-stylized_demo";
+    src = fetchurl {
+      url = "http://ue4linux.raxxy.com/stylized_demo.zip";
+      sha256 = "1676ridmj8rk4y4hbdscfnnka5l636av1xxl0qwvk236kq9j7v0l";
+    };
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9bdf2462406e..419050bfbf19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10554,6 +10554,8 @@ let
 
   urbanterror = callPackage ../games/urbanterror { };
 
+  ue4demos = recurseIntoAttrs (callPackage ../games/ue4demos { });
+
   ut2004demo = callPackage ../games/ut2004demo { };
 
   vdrift = callPackage ../games/vdrift { };
