From: "Patrick J. Henning" <path@fea.st>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] infra-arcana: init at rev e50a5ff4
Date: Wed, 20 May 2020 20:36:33 +0000
Message-ID: <88455.patch.3ddb5c4ebf9a@nixpkgs.nixlore.dev>
In-Reply-To: <88455@nixpkgs.nixlore.dev>
References: <88455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88455/commits/3ddb5c4ebf9a0e71e7874ba57fda0a9e9e56bb1d
X-GitHub-Login: pjhenning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a package for the rougelike game Infra Arcana :)
---
 pkgs/games/infra-arcana/build.sh       | 60 ++++++++++++++++++++++++++
 pkgs/games/infra-arcana/default.nix    | 30 +++++++++++++
 pkgs/games/infra-arcana/sdl2find.patch | 31 +++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 4 files changed, 123 insertions(+)
 create mode 100644 pkgs/games/infra-arcana/build.sh
 create mode 100644 pkgs/games/infra-arcana/default.nix
 create mode 100644 pkgs/games/infra-arcana/sdl2find.patch

diff --git a/pkgs/games/infra-arcana/build.sh b/pkgs/games/infra-arcana/build.sh
new file mode 100644
index 000000000000..8beb030faed7
--- /dev/null
+++ b/pkgs/games/infra-arcana/build.sh
@@ -0,0 +1,60 @@
+source $stdenv/setup
+PATH=${cmake}/bin:$PATH
+
+configurePhase() {
+	:
+}
+
+buildPhase() {
+	:
+}
+
+installPhase() {
+	:
+}
+
+checkPhase() {
+	:
+}
+
+fixupPhase() {
+	:
+}
+
+installCheckPhase() {
+	:
+}
+
+distPhase() {
+	:
+}
+
+genericBuild
+
+mkdir build
+cd build
+CXXFLAGS="-Wno-narrowing" SDL2DIR=$SDL2 SDL2_PATH=$SDL2DEV SDL2_LIBRARY_TEMP=${SDL2}/lib SDL2IMAGEDIR=$SDL2_image SDL2MIXERDIR=$SDL2_mixer cmake -DCMAKE_INSTALL_PREFIX=${out}/ia-bin -DCMAKE_BUILD_TYPE=Release -DSDL2_INCLUDE_DIR=${SDL2DEV}/include/SDL2 $src
+
+make -j${NIX_BUILD_CORES} ia
+
+cd ..
+
+mkdir ${out}
+
+mkdir ${out}/bin
+
+cp -r ./build ${out}/bin
+
+mv ${out}/bin/build ${out}/bin/ia-files
+
+BINDIR=${out}/bin
+
+# Based on 'infra-arcana.sh' script from https://aur.archlinux.org/packages/infra-arcana/
+cat << EOF > ${out}/bin/infra-arcana
+#!/usr/bin/env bash
+cd "${BINDIR}"/ia-files
+./ia
+
+EOF
+
+chmod +x ${out}/bin/infra-arcana
diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
new file mode 100644
index 000000000000..ae3dca210552
--- /dev/null
+++ b/pkgs/games/infra-arcana/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitLab, cmake, SDL2, SDL2_image, SDL2_mixer }:
+
+stdenv.mkDerivation {
+	name = "infra-arcana";
+	builder = ./build.sh;
+	src = fetchFromGitLab {
+		owner = "martin-tornqvist";
+		repo = "ia";
+		rev = "e50a5ff4";
+		sha256 = "0fgz6y0fahy7nrwip6k6392msvq5z1zbbrsrzrqam324rcb7rsmb";
+	};
+	patches = [ ./sdl2find.patch ];
+	inherit cmake;
+	inherit SDL2;
+	SDL2DEV = SDL2.dev;
+	inherit SDL2_image;
+	inherit SDL2_mixer;
+	meta = with stdenv.lib; {
+		homepage = "https://sites.google.com/site/infraarcana/";
+		description = "A Roguelike inspired by the horror fiction of writer H.P. Lovecraft";
+		longDescription = ''Infra Arcana is a Roguelike set in the early 20th century. The goal is to explore the lair of a dreaded cult 		called The Church of Starry Wisdom. Buried deep beneath their hallowed grounds lies an artifact called The Shining Trapezohedron - a window to all secrets of the universe. Your ultimate goal is to unearth this artifact.
+
+			The theme and inspiration for this game comes mainly from the horror fiction writer H.P. Lovecraft. The game also draws flavor from various B-horror movies, as well as the first-person shooter PC game Blood.
+
+			Infra Arcana adheres to the virtues of the Roguelike genre - high replay value and challenging tactical gameplay.
+		'';
+		license = licenses.agpl3Plus;
+		platforms = platforms.linux;
+	};
+}
diff --git a/pkgs/games/infra-arcana/sdl2find.patch b/pkgs/games/infra-arcana/sdl2find.patch
new file mode 100644
index 000000000000..cfe391ac8bdf
--- /dev/null
+++ b/pkgs/games/infra-arcana/sdl2find.patch
@@ -0,0 +1,31 @@
+From 45ace6fa3b111278b2ca9c7bca5f22270747fd69 Mon Sep 17 00:00:00 2001
+From: "Patrick J. Henning" <path@fea.st>
+Date: Tue, 19 May 2020 02:27:11 -0700
+Subject: [PATCH] Only search manually specified SDL2_PATH (nix)
+
+---
+ cmake/FindSDL2.cmake | 8 --------
+ 1 file changed, 8 deletions(-)
+
+diff --git a/cmake/FindSDL2.cmake b/cmake/FindSDL2.cmake
+index 0badaa10..c472a55c 100644
+--- a/cmake/FindSDL2.cmake
++++ b/cmake/FindSDL2.cmake
+@@ -68,14 +68,6 @@
+ message("<FindSDL2.cmake>")
+ 
+ SET(SDL2_SEARCH_PATHS
+-	~/Library/Frameworks
+-	/Library/Frameworks
+-	/usr/local
+-	/usr
+-	/sw # Fink
+-	/opt/local # DarwinPorts
+-	/opt/csw # Blastwave
+-	/opt
+ 	${SDL2_PATH}
+ )
+ 
+-- 
+2.24.0
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa3e4153a43c..1fdefbd44df4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23617,6 +23617,8 @@ in
 
   icbm3d = callPackage ../games/icbm3d { };
 
+  infra-arcana = callPackage ../games/infra-arcana { };
+
   ingen = callPackage ../applications/audio/ingen {
     inherit (pythonPackages) rdflib;
   };
