From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/75] Use stdenv.shell instead of /bin/sh
Date: Sat, 18 Jul 2015 16:55:38 +0000
Message-ID: <8881.patch.041459a0d2da@nixpkgs.nixlore.dev>
In-Reply-To: <8881@nixpkgs.nixlore.dev>
References: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881/commits/041459a0d2da7fa4dbdd8506812e0a17ed750872
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gsb/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/gsb/default.nix b/pkgs/games/gsb/default.nix
index 4c1a385baaf9..159eb991472c 100644
--- a/pkgs/games/gsb/default.nix
+++ b/pkgs/games/gsb/default.nix
@@ -7,12 +7,12 @@ assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
 stdenv.mkDerivation rec {
   name = "gsb-1.56.0";
 
-  goBuyItNow = '' 
+  goBuyItNow = ''
     We cannot download the full version automatically, as you require a license.
     Once you bought a license, you need to add your downloaded version to the nix store.
     You can do this by using "nix-prefetch-url file://gsb1324679796.tar.gz" in the
     directory where you saved it.
-  ''; 
+  '';
 
   src = requireFile {
      message = goBuyItNow;
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   phases = "unpackPhase installPhase";
 
   # XXX: stdenv.lib.makeLibraryPath doesn't pick up /lib64
-  libPath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc stdenv.cc.libc ] 
+  libPath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc stdenv.cc.libc ]
     + ":" + stdenv.lib.makeLibraryPath [ SDL SDL_image libjpeg62 libpng12 mesa ]
     + ":" + stdenv.lib.makeLibraryPath [ curl3 openal libvorbis libogg ]
     + ":" + stdenv.lib.makeLibraryPath [ libX11 libXext libXft fontconfig zlib ]
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     #makeWrapper doesn't do cd. :(
 
     cat > $out/bin/GSB << EOF
-    #!/bin/sh
+    #! ${stdenv.shell}
     cd $out/libexec/positech/GSB
     exec ./GSB.bin.$arch
     EOF
