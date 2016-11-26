From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] allegro5unstable: removed
Date: Sat, 26 Nov 2016 20:49:22 +0000
Message-ID: <20745.patch.ec74f36ccc25@nixpkgs.nixlore.dev>
In-Reply-To: <20745@nixpkgs.nixlore.dev>
References: <20745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20745/commits/ec74f36ccc25526f551bdbb66b20a8046865c156
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/allegro/5-unstable.nix          | 36 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 38 deletions(-)
 delete mode 100644 pkgs/development/libraries/allegro/5-unstable.nix

diff --git a/pkgs/development/libraries/allegro/5-unstable.nix b/pkgs/development/libraries/allegro/5-unstable.nix
deleted file mode 100644
index e5a2c38ddab7..000000000000
--- a/pkgs/development/libraries/allegro/5-unstable.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchurl, texinfo, libXext, xextproto, libX11, xproto
-, libXpm, libXt, libXcursor, alsaLib, cmake, zlib, libpng, libvorbis
-, libXxf86dga, libXxf86misc, xf86dgaproto, xf86miscproto
-, xf86vidmodeproto, libXxf86vm, openal, mesa, kbproto, libjpeg, flac
-, inputproto, libXi, fixesproto, libXfixes }:
-
-stdenv.mkDerivation rec {
-  name = "allegro-${version}";
-  version = "5.1.11";
-
-  src = fetchurl {
-    url = "http://download.gna.org/allegro/allegro-unstable/${version}/${name}.tar.gz";
-    sha256 = "0zz07gdyc6xflpvkknwgzsyyyh9qiwd69j42rm9cw1ciwcsic1vs";
-  };
-
-  buildInputs = [
-    texinfo libXext xextproto libX11 xproto libXpm libXt libXcursor
-    alsaLib cmake zlib libpng libvorbis libXxf86dga libXxf86misc
-    xf86dgaproto xf86miscproto xf86vidmodeproto libXxf86vm openal mesa
-    kbproto libjpeg flac inputproto libXi fixesproto libXfixes
-  ];
-
-  patchPhase = ''
-    sed -e 's@/XInput2.h@/XI2.h@g' -i CMakeLists.txt "src/"*.c
-  '';
-
-  cmakeFlags = [ "-DCMAKE_SKIP_RPATH=ON" ];
-
-  meta = with stdenv.lib; {
-    description = "A game programming library";
-    homepage = http://liballeg.org/;
-    license = licenses.zlib;
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abd483d47773..c3c66181140f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6477,8 +6477,6 @@ in
 
   allegro = callPackage ../development/libraries/allegro {};
   allegro5 = callPackage ../development/libraries/allegro/5.nix {};
-  allegro5unstable = callPackage
-    ../development/libraries/allegro/5-unstable.nix {};
 
   amrnb = callPackage ../development/libraries/amrnb { };
 
