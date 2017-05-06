From: "whitequark" <whitequark@whitequark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solvespace: remove
Date: Sat, 06 May 2017 22:37:39 +0000
Message-ID: <25569.patch.024f6e2ffcca@nixpkgs.nixlore.dev>
In-Reply-To: <25569@nixpkgs.nixlore.dev>
References: <25569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25569/commits/024f6e2ffcca6bf3e148216bcd3376d0f33690a4
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/solvespace/default.nix           | 39 -------------------
 1 file changed, 39 deletions(-)
 delete mode 100644 pkgs/applications/graphics/solvespace/default.nix

diff --git a/pkgs/applications/graphics/solvespace/default.nix b/pkgs/applications/graphics/solvespace/default.nix
deleted file mode 100644
index ab5a81d6add6..000000000000
--- a/pkgs/applications/graphics/solvespace/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ stdenv, fetchgit, autoreconfHook, fltk13
-, libjpeg, libpng, mesa, pkgconfig }:
-
-stdenv.mkDerivation {
-  name = "solvespace-2.0";
-  src = fetchgit {
-    url = "https://github.com/jwesthues/solvespace.git";
-    sha256 = "0m6zlx1kiqxkm6szdsnywwr6spnb7xjg6vqsq30nrr44cx37w861";
-    rev = "e587d0e";
-  };
-
-  # Fixup build after glibc-2.25.
-  postPatch = ''
-    sed 's/\<CHAR_WIDTH\>/CHARWIDTH/g' \
-      -i src/{fltk/fltkmain.cpp,glhelper.cpp,textwin.cpp,toolbar.cpp,ui.h}
-  '';
-
-  # e587d0e fails with undefined reference errors if make is called
-  # twice. Ugly workaround: Build while installing.
-  dontBuild = true;
-  enableParallelBuilding = false;
-
-  buildInputs = [
-    autoreconfHook
-    fltk13
-    libjpeg
-    libpng
-    mesa
-    pkgconfig
-  ];
-
-  meta = {
-    description = "A parametric 3d CAD program";
-    license = stdenv.lib.licenses.gpl3;
-    maintainers = with stdenv.lib.maintainers; [ the-kenny ];
-    platforms = stdenv.lib.platforms.linux;
-    homepage = http://solvespace.com;
-  };
-}
