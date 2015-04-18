From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Atari800: no more ROM install
Date: Sat, 18 Apr 2015 00:27:19 +0000
Message-ID: <7437.patch.28f5eccd8df2@nixpkgs.nixlore.dev>
In-Reply-To: <7437@nixpkgs.nixlore.dev>
References: <7437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7437/commits/28f5eccd8df275e4ccf8775d810b34c69984856f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, the expression will not install ROM files anymore. It is easier the
final user install them locally by himself, in a local directory.
Also, it appears that there is a missing ROM in the package provided by
the project's site.
---
 pkgs/misc/emulators/atari800/builder.sh  | 13 -------------
 pkgs/misc/emulators/atari800/default.nix |  8 ++------
 2 files changed, 2 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/misc/emulators/atari800/builder.sh

diff --git a/pkgs/misc/emulators/atari800/builder.sh b/pkgs/misc/emulators/atari800/builder.sh
deleted file mode 100644
index afb9404657ae..000000000000
--- a/pkgs/misc/emulators/atari800/builder.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-source $stdenv/setup
-
-preConfigure() {
-    cd src
-}
-
-postInstall() {
-    romsDir=$out/share/atari800/roms
-    mkdir -p $romsDir
-    unzip $rom -d $romsDir
-}
-
-genericBuild
diff --git a/pkgs/misc/emulators/atari800/default.nix b/pkgs/misc/emulators/atari800/default.nix
index fb79b3379bdc..af8d64982a0b 100644
--- a/pkgs/misc/emulators/atari800/default.nix
+++ b/pkgs/misc/emulators/atari800/default.nix
@@ -5,22 +5,18 @@ with stdenv.lib;
 stdenv.mkDerivation rec{
   name = "atari800-${version}";
   version = "3.1.0";
-  builder = ./builder.sh;
 
   src = fetchurl {
     url = "mirror://sourceforge/atari800/atari800/${version}/${name}.tar.gz";
     sha256 = "030yz5l1wyq9l0dmiimiiwpzrjr43whycd409xhhpnrdx76046wh";
   };
 
-  rom = fetchurl {
-    url = http://downloads.sourceforge.net/project/atari800/ROM/Original%20XL%20ROM/xf25.zip;
-    sha256 = "12jbawxs04i0wm3910n7f3phsybdp8nndxc0xlsnzp8k0k8hmblq";
-  };
-
   buildInputs = [ unzip zlib SDL readline mesa libX11 ];
 
   configureFlags = "--target=default --with-video=sdl --with-sound=sdl --with-readline --with-opengl --with-x --enable-riodevice";
 
+  preConfigure = "cd src";
+
   meta = {
     homepage = "http://atari800.sourceforge.net/";
     description = "An Atari 8-bit emulator";
