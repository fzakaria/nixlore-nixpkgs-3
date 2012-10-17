From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] - World of Goo: demo and full versions
Date: Wed, 17 Oct 2012 03:22:49 +0000
Message-ID: <159.patch.ea3a1cb3f08c@nixpkgs.nixlore.dev>
In-Reply-To: <159@nixpkgs.nixlore.dev>
References: <159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159/commits/ea3a1cb3f08cd17be755eb767756ecf0fbbf47e7
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/worldofgoo/default.nix | 74 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  6 +++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/games/worldofgoo/default.nix

diff --git a/pkgs/games/worldofgoo/default.nix b/pkgs/games/worldofgoo/default.nix
new file mode 100644
index 000000000000..2a5c3b8532b8
--- /dev/null
+++ b/pkgs/games/worldofgoo/default.nix
@@ -0,0 +1,74 @@
+{ stdenv, config, requireFile, makeWrapper
+, libX11, libXext, libXau, libxcb, libXdmcp , SDL, SDL_mixer, libvorbis, mesa
+, demo ? true }:
+
+# TODO: add i686 support
+
+stdenv.mkDerivation rec {
+  name = if demo 
+    then "WorldOfGooDemo-1.41"
+    else "WorldofGoo-1.41";
+
+  src = if stdenv.system == "x86_64-linux"
+    then if demo 
+      then 
+        requireFile {
+           message = ''
+             We cannot download the demo version automatically, please go to 
+             http://worldofgoo.com/dl2.php?lk=demo, then add it to your nix store.
+             You can do this by using "nix-prefetch-url file://WorldOfGooDemo.1.41.tar.gz" in the
+             directory where you saved it.
+             '';
+           name = "WorldOfGooDemo.1.41.tar.gz";
+           sha256 = "0ndcix1ckvcj47sgndncr3hxjcg402cbd8r16rhq4cc43ibbaxri";
+         }
+      else
+        requireFile {
+           message = ''
+             We cannot download the commercial version automatically, as you require a license.
+             Once you bought a license, you need to add your downloaded version to the nix store.
+             You can do this by using "nix-prefetch-url file://WorldOfGooSetup.1.41.tar.gz" in the
+             directory where you saved it.
+             '';
+           name = "WorldOfGooSetup.1.41.tar.gz";
+           sha256 = "0rj5asx4a2x41ncwdby26762my1lk1gaqar2rl8dijfnpq8qlnk7";
+         }
+    else
+      throw ''
+        This World of Goo nix package only supports linux and x86-64 cpus. i686
+        binaries exist, but this expression needs to be updated to support them.
+      '';
+
+  phases = "unpackPhase installPhase";
+  buildInputs = [ makeWrapper ];
+
+  # XXX: stdenv.lib.makeLibraryPath doesn't pick up /lib64
+  libPath = stdenv.lib.makeLibraryPath [ stdenv.gcc.gcc stdenv.gcc.libc ] 
+    + ":" + stdenv.lib.makeLibraryPath [libX11 libXext libXau libxcb libXdmcp SDL SDL_mixer libvorbis mesa ]
+    + ":" + stdenv.gcc.gcc + "/lib64";
+
+  installPhase = ''
+    ensureDir $out/libexec/2dboy/WorldOfGoo/
+    ensureDir $out/bin
+
+    patchelf --interpreter "$(cat $NIX_GCC/nix-support/dynamic-linker)" --set-rpath $libPath ./WorldOfGoo.bin64
+
+    cp -r * $out/libexec/2dboy/WorldOfGoo/
+
+    makeWrapper $out/libexec/2dboy/WorldOfGoo/WorldOfGoo.bin64 $out/bin/WorldOfGoo
+  '';
+
+  meta = {
+    description = "A physics based puzzle game";
+    longDescription = ''
+      World of Goo is a physics based puzzle / construction game. The millions of Goo
+      Balls who live in the beautiful World of Goo don't know that they are in a
+      game, or that they are extremely delicious.
+    '';
+    homepage = http://worldofgoo.com;
+    license = [ "proprietary" ];
+    maintainers = with stdenv.lib.maintainers; [ jcumming ];
+    #platforms = with stdenv.lib.platforms; linux; // no hydra builds
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8bbe6bc588d6..cd17e14ae6be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8316,6 +8316,12 @@ let
     libpng = libpng12;
   };
 
+  worldofgoo = callPackage ../games/worldofgoo { };
+
+  worldofgoofull = callPackage ../games/worldofgoo {
+    demo = false;
+  };
+
   xboard = builderDefsPackage (import ../games/xboard) {
     inherit (xlibs) libX11 xproto libXt libXaw libSM
       libICE libXmu libXext libXpm;
