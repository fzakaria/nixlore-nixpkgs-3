From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] blackshades-elite-svn: remove
Date: Sun, 18 Nov 2018 18:26:39 +0000
Message-ID: <50614.patch.fd90988cb05a@nixpkgs.nixlore.dev>
In-Reply-To: <50614@nixpkgs.nixlore.dev>
References: <50614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50614/commits/fd90988cb05a44370374c3dbec78d5f066f13dc4
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gna.org forge is closed and upstream repo was not relocated
---
 pkgs/games/blackshadeselite/default.nix | 38 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 2 files changed, 40 deletions(-)
 delete mode 100644 pkgs/games/blackshadeselite/default.nix

diff --git a/pkgs/games/blackshadeselite/default.nix b/pkgs/games/blackshadeselite/default.nix
deleted file mode 100644
index 25b9321bec39..000000000000
--- a/pkgs/games/blackshadeselite/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{stdenv, fetchsvn, SDL, libGLU_combined, openal, libvorbis, freealut, SDL_image, popt}:
-
-stdenv.mkDerivation rec {
-  name = "blackshades-elite-svn-29";
-  src = fetchsvn {
-    url = svn://svn.gna.org/svn/blackshadeselite/trunk;
-    rev = "29";
-    sha256 = "1lkws5pqpgcgdlar11waikp6y41z678457n9jcik7nhn53cjjr1s";
-  };
-
-  NIX_LDFLAGS = "-lSDL_image";
-  NIX_CFLAGS_COMPILE = "-fpermissive";
-
-  buildInputs = [ SDL SDL_image libGLU_combined openal libvorbis freealut popt ];
-
-  patchPhase = ''
-    sed -i -e s,Data/,$out/opt/$name/Data/,g \
-      -e s,Data:,$out/opt/$name/Data/,g \
-      Source/*.cpp
-    sed -i -e s/-march=pentium-m// Makefile
-    sed -i -e '/include "Window.h"/a#include <cstring>' -e 's/strcmp/std::strcmp/' \
-      Source/Window.cpp
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin $out/opt/$name
-    cp objs/blackshades $out/bin/blackshadeselite
-    cp -R Data IF* Readme $out/opt/$name/
-  '';
-
-  meta = {
-    homepage = http://home.gna.org/blackshadeselite/;
-    description = "Fork of Black Shades";
-    license = stdenv.lib.licenses.gpl2Plus; # Says its gna.org project page
-    maintainers = with stdenv.lib.maintainers; [viric];
-    platforms = with stdenv.lib.platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bfe527ec135..d90d69bf7edf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20200,8 +20200,6 @@ with pkgs;
 
   blackshades = callPackage ../games/blackshades { };
 
-  blackshadeselite = callPackage ../games/blackshadeselite { };
-
   blobby = callPackage ../games/blobby { };
 
   boohu = callPackage ../games/boohu { };
