From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Remove andyetitmoves
Date: Mon, 07 Apr 2014 14:14:12 +0000
Message-ID: <2160.patch.68bac6f46b6d@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160/commits/68bac6f46b6da860505b4dfa379cb0b50c940c0e
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile should not be used in nixpkgs
---
 pkgs/games/andyetitmoves/default.nix | 75 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 pkgs/top-level/release-python.nix    |  1 -
 3 files changed, 78 deletions(-)
 delete mode 100644 pkgs/games/andyetitmoves/default.nix

diff --git a/pkgs/games/andyetitmoves/default.nix b/pkgs/games/andyetitmoves/default.nix
deleted file mode 100644
index cf3f6e1563b8..000000000000
--- a/pkgs/games/andyetitmoves/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ stdenv, fetchurl, libvorbis, libogg, libtheora, SDL, libXft, SDL_image, zlib, libX11, libpng, openal, requireFile, commercialVersion ? false }:
-
-let plainName = "andyetitmoves";
-    version   = "1.2.2";
-in
-
-stdenv.mkDerivation rec {
-  name = "${plainName}-${version}";
-
-  src = if stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux"
-    then
-      let postfix        = if stdenv.system == "i686-linux" then "i386" else "x86_64";
-          commercialName = "${plainName}-${version}_${postfix}.tar.gz";
-          demoUrl        = "http://www.andyetitmoves.net/demo/${plainName}Demo-${version}_${postfix}.tar.gz";
-      in
-      if commercialVersion
-        then requireFile {
-               message = ''
-                 We cannot download the commercial version automatically, as you require a license.
-                 Once you bought a license, you need to add your downloaded version to the nix store.
-                 You can do this by using "nix-prefetch-url file:///\$PWD/${commercialName}" in the
-                 directory where yousaved it.
-               '';
-               name = commercialName;
-               sha256 = if stdenv.system == "i686-linux"
-                          then "15wvzmmidvykwjrbnq70h5jrvnjx1hcrm0357qj85q4aqbzavh01"
-                          else "1v8z16qa9ka8sf7qq45knsxj87s6sipvv3a7xq11pb5xk08fb2ql";
-             }
-        else fetchurl {
-               url = demoUrl;
-               sha256 = if stdenv.system == "i686-linux"
-                          then "0f14vrrbq05hsbdajrb5y9za65fpng1lc8f0adb4aaz27x7sh525"
-                          else "0mg41ya0b27blq3b5498kwl4rj46dj21rcd7qd0rw1kyvr7sx4v4";
-             }
-    else
-      throw "And Yet It Moves nix package only supports linux and intel cpu's.";
-
-  phases = "unpackPhase installPhase";
-
-  installPhase = ''
-    ensureDir $out/{opt/andyetitmoves,bin}
-    cp -r * $out/opt/andyetitmoves/
-
-    fullPath=${stdenv.gcc.gcc}/lib64
-    for i in $nativeBuildInputs; do
-      fullPath=$fullPath''${fullPath:+:}$i/lib
-    done
-
-    binName=${if commercialVersion then "AndYetItMoves" else "AndYetItMovesDemo"}
-
-    patchelf --set-interpreter $(cat $NIX_GCC/nix-support/dynamic-linker) --set-rpath $fullPath $out/opt/andyetitmoves/lib/$binName
-    cat > $out/bin/$binName << EOF
-    #!/bin/sh
-    cd $out/opt/andyetitmoves
-    exec ./lib/$binName
-    EOF
-    chmod +x $out/bin/$binName
-  '';
-
-  buildInputs = [libvorbis libogg libtheora SDL libXft SDL_image zlib libX11 libpng openal];
-
-  meta = {
-    description = "Physics/Gravity Platform game";
-
-    longDescription = ''
-      And Yet It Moves is an award-winning physics-based platform game in which players rotate the game world at will to solve challenging puzzles. Tilting the world turns walls into floors, slides into platforms, and stacks of rocks into dangerous hazards.
-    '';
-
-    homepage = http://www.andyetitmoves.net/;
-
-    license = "unfree";
-
-    maintainers = with stdenv.lib.maintainers; [bluescreen303];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 086ae58d33e1..2186b1f4b885 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9560,8 +9560,6 @@ let
 
   alienarena = callPackage ../games/alienarena { };
 
-  andyetitmoves = if stdenv.isLinux then callPackage ../games/andyetitmoves {} else null;
-
   anki = callPackage ../games/anki { };
 
   asc = callPackage ../games/asc {
diff --git a/pkgs/top-level/release-python.nix b/pkgs/top-level/release-python.nix
index 13b5a43b3403..bffdd4604484 100644
--- a/pkgs/top-level/release-python.nix
+++ b/pkgs/top-level/release-python.nix
@@ -54,7 +54,6 @@ let
   amuleDaemon = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   amuleGui = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   androidsdk_4_1 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
-  andyetitmoves = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   ant = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   antlr = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
   antlr3 = { type = "job"; systems = ["x86_64-linux"]; schedulingPriority = 4; };
