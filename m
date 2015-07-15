From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hawknl and fakenes: delete abandonware
Date: Wed, 15 Jul 2015 14:59:57 +0000
Message-ID: <8841.patch.59b33b01efe1@nixpkgs.nixlore.dev>
In-Reply-To: <8841@nixpkgs.nixlore.dev>
References: <8841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8841/commits/59b33b01efe1b0bbca10329f5333167b2ef1b55a
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hawknl is abandonware: the project website now belongs to a completely
different entity and the source url returns 404. There are no mirrors.

This patch also deletes fakenes, the only reverse dependency of
hawknl in nixpkgs.
---
 pkgs/development/libraries/hawknl/default.nix | 28 -------
 pkgs/misc/emulators/fakenes/build.patch       | 84 -------------------
 pkgs/misc/emulators/fakenes/default.nix       | 28 -------
 pkgs/top-level/all-packages.nix               |  4 -
 4 files changed, 144 deletions(-)
 delete mode 100644 pkgs/development/libraries/hawknl/default.nix
 delete mode 100644 pkgs/misc/emulators/fakenes/build.patch
 delete mode 100644 pkgs/misc/emulators/fakenes/default.nix

diff --git a/pkgs/development/libraries/hawknl/default.nix b/pkgs/development/libraries/hawknl/default.nix
deleted file mode 100644
index 290f411cbf49..000000000000
--- a/pkgs/development/libraries/hawknl/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{stdenv, fetchurl, unzip}:
-
-stdenv.mkDerivation {
-	name = "hawknl-1.34";
-	src = fetchurl {
-		url = http://hawksoft.com/download/files/HawkNL168src.zip;
-		sha256 = "11shn2fbxj3w0j77w0234pqyj1368x686kkgv09q5yqhi1cdp028";
-	};
-
-  buildInputs = [ unzip ];
-
-  makefile = "makefile.linux";
-
-  patchPhase = ''
-    sed -i s/soname,NL/soname,libNL/ src/makefile.linux
-  '';
-
-  preInstall = ''
-    sed -i s,/usr/local,$out, src/makefile.linux
-    mkdir -p $out/lib $out/include
-  '';
-
-  meta = {
-    homepage = http://hawksoft.com/hawknl/;
-    description = "Free, open source, game oriented network API";
-    license = stdenv.lib.licenses.lgpl2Plus;
-  };
-}
diff --git a/pkgs/misc/emulators/fakenes/build.patch b/pkgs/misc/emulators/fakenes/build.patch
deleted file mode 100644
index 90799d977a14..000000000000
--- a/pkgs/misc/emulators/fakenes/build.patch
+++ /dev/null
@@ -1,84 +0,0 @@
-diff --git a/build/openal.cbd b/build/openal.cbd
-index d18e62d..74af061 100644
---- a/build/openal.cbd
-+++ b/build/openal.cbd
-@@ -23,7 +23,7 @@ CFLAGS += ' -DUSE_OPENAL'
- # --
- 
- do ifplat unix
--   LDFLAGS += ' `openal-config --libs`'
-+   LDFLAGS += ' -lopenal'
- else
-    LDFLAGS += ' -lOpenAL32'
- done
-diff --git a/build/alleggl.cbd b/build/alleggl.cbd
-index e2708ff..e826371 100644
---- a/build/alleggl.cbd
-+++ b/build/alleggl.cbd
-@@ -22,7 +22,7 @@ CFLAGS += ' -DUSE_ALLEGROGL'
- 
- # --
- 
--LIBAGL = agl
-+LIBAGL = alleggl
- 
- ifopt debug LIBAGL = 'agld'
-
-diff --git a/src/apu.cpp b/src/apu.cpp
-index af59f1c..893a798 100644
---- a/src/apu.cpp
-+++ b/src/apu.cpp
-@@ -1930,7 +1930,7 @@ static void amplify(real& sample)
-          gain -= releaseRate;
-       }
- 
--      real output = (1.0 / max(gain, EPSILON));
-+      real output = (1.0 / MAX(gain, EPSILON));
-       output = fixf(output, apu_agc_gain_floor, apu_agc_gain_ceiling);
-       sample *= output;
-    }
-diff --git a/src/audio.cpp b/src/audio.cpp
-index b9650dc..c21c05e 100644
---- a/src/audio.cpp
-+++ b/src/audio.cpp
-@@ -7,6 +7,7 @@
-    You must read and accept the license prior to use. */
- 
- #include <allegro.h>
-+#include <cstdio>
- #include <cstdlib>
- #include <cstring>
- #include <vector>
-@@ -234,7 +235,7 @@ void audio_update(void)
-          const unsigned queuedFrames = (audioQueue.size() / audio_channels);
-          if(queuedFrames > 0) {
-             // Determine how many frames we want to make room for.
--            const unsigned framesToAdd = min(queuedFrames, audio_buffer_size_frames);
-+            const unsigned framesToAdd = MIN(queuedFrames, audio_buffer_size_frames);
-             // Make room for the frames in the buffer.
-             const unsigned framesToMove = (audioBufferedFrames - framesToAdd);
-             if(framesToMove > 0) {
-@@ -258,7 +259,7 @@ void audio_update(void)
-          // Determine how many frames are available in the buffer.
-          const unsigned bufferableFrames = (audio_buffer_size_frames - audioBufferedFrames);
-          // Determine the number of frames to copy to the buffer.
--         const unsigned framesToCopy = min(queuedFrames, bufferableFrames);
-+         const unsigned framesToCopy = MIN(queuedFrames, bufferableFrames);
- 
-          // Copy frames to the buffer.
-          for(unsigned frame = 0; frame < framesToCopy; frame++) {
-diff --git a/src/include/common.h b/src/include/common.h
-index be28795..e2d21d1 100644
---- a/src/include/common.h
-+++ b/src/include/common.h
-@@ -41,8 +41,10 @@ extern "C" {
- #define true   TRUE
- #define false  FALSE
- 
-+/*
- #define min(x,y)   MIN((x),(y))
- #define max(x,y)   MAX((x),(y))
-+*/
- 
- #define true_or_false(x)   ((x) ? true : false)
- 
diff --git a/pkgs/misc/emulators/fakenes/default.nix b/pkgs/misc/emulators/fakenes/default.nix
deleted file mode 100644
index 5462f7727033..000000000000
--- a/pkgs/misc/emulators/fakenes/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{stdenv, fetchurl, allegro, openal, mesa, zlib, hawknl, freeglut, libX11,
-  libXxf86vm, libXcursor, libXpm }:
-
-stdenv.mkDerivation { 
-  name = "fakenes-0.5.9b3";
-  src = fetchurl {
-    url = mirror://sourceforge/fakenes/fakenes-0.5.9-beta3.tar.gz;
-    sha256 = "026h67s4pzc1vma59pmzk02iy379255qbai2q74wln9bxqcpniy4";
-  };
-
-  buildInputs = [ allegro openal mesa zlib hawknl freeglut libX11
-    libXxf86vm libXcursor libXpm ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp fakenes $out/bin
-  '';
-
-  NIX_LDFLAGS = "-lX11 -lXxf86vm -lXcursor -lXpm"; 
-
-  patches = [ ./build.patch ];
-
-  meta = {
-    homepage = http://fakenes.sourceforge.net/;
-    license = stdenv.lib.licenses.gpl2Plus;
-    description = "Portable Open Source NES Emulator";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3e7849dd1a4..224512e195f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6521,8 +6521,6 @@ let
     withGraphite2 = true;
   };
 
-  hawknl = callPackage ../development/libraries/hawknl { };
-
   herqq = callPackage ../development/libraries/herqq { };
 
   hidapi = callPackage ../development/libraries/hidapi {
@@ -14581,8 +14579,6 @@ let
 
   electricsheep = callPackage ../misc/screensavers/electricsheep { };
 
-  fakenes = callPackage ../misc/emulators/fakenes { };
-
   faust = callPackage ../applications/audio/faust { };
 
   faust2alqt = callPackage ../applications/audio/faust/faust2alqt.nix { };
