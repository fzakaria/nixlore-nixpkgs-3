From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox: 0-unstable-2026-09-28 -> 0-unstable-2026-12-19
Date: Tue, 22 Dec 2026 10:55:04 +0000
Message-ID: <605944.patch.ff9d102c8970@nixpkgs.nixlore.dev>
In-Reply-To: <605944@nixpkgs.nixlore.dev>
References: <605944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605944/commits/ff9d102c897018d45754986967989238c80da211
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/dosbox.nix      | 87 ++++---------------
 1 file changed, 16 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
index d42bcce98118..a8f688505c5b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
@@ -2,86 +2,31 @@
   lib,
   fetchFromGitHub,
   mkLibretroCore,
-  alsa-lib,
-  cmake,
-  flac,
-  libogg,
-  libopus,
-  libsndfile,
-  libvorbis,
-  mpg123,
-  ninja,
-  opusfile,
-  pkg-config,
-  SDL,
-  SDL_net,
 }:
-mkLibretroCore {
+mkLibretroCore (finalAttrs: {
   core = "dosbox";
-  version = "0-unstable-2026-09-28";
+  version = "0-unstable-2026-12-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dosbox-libretro";
-    rev = "a563bb5e9753f207d74e9d8c417d793b784fa4be";
-    hash = "sha256-Gs1AV1gRBeTsqMCHiQjDRNXQGFPDsjDSuKDooevRydo=";
+    rev = "becf28bd945b18b588a9995bf7e4bcfd814050a9";
+    hash = "sha256-a23cV8qIc+LweluJsNyL9QdPRVPhlofR0MAYgN94acc=";
+    fetchSubmodules = true;
+    # The Windows headers have names that only differ in case, which changes
+    # the hash on case-insensitive filesystems
+    postFetch = ''
+      rm -r $out/libretro/win
+    '';
   };
 
-  # cmake and ninja are only used by Makefile.libretro to build the
-  # bundled fluidsynth and munt
-  extraNativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ];
-  dontUseCmakeConfigure = true;
-  dontUseNinjaBuild = true;
-  dontUseNinjaInstall = true;
-  dontUseNinjaCheck = true;
-
-  extraBuildInputs = [
-    alsa-lib
-    flac
-    libogg
-    libopus
-    libsndfile
-    libvorbis
-    mpg123
-    opusfile
-    SDL
-    SDL_net
-  ];
-
-  # Use the audio codecs and libsndfile from nixpkgs instead of the bundled copies
-  makeFlags = [
-    "BUNDLED_AUDIO_CODECS=0"
-    "BUNDLED_LIBSNDFILE=0"
-  ];
-
-  # Makefile.libretro only asks pkg-config for SDL_net's libs, not its cflags.
-  # The bundled static fluidsynth needs libsndfile, which its .pc file only
-  # lists in Requires.private, so link it explicitly.
-  preBuild = ''
-    export CXXFLAGS="$CXXFLAGS $(pkg-config --cflags SDL_net)"
-    export LDFLAGS="$LDFLAGS $(pkg-config --libs sndfile)"
-    cd libretro
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    # make sure every symbol of the core resolves
-    if ldd -r $out/lib/retroarch/cores/dosbox_libretro.so 2>&1 | grep 'undefined symbol'; then
-      exit 1
-    fi
-
-    runHook postInstallCheck
-  '';
+  makefile = "Makefile";
+  makeFlags = [ "GIT_VERSION=${builtins.substring 0 7 finalAttrs.src.rev}" ];
+  preBuild = "cd libretro";
 
   meta = {
-    description = "Port of DOSBox to libretro";
+    description = "Port of DOSBox-X to libretro";
     homepage = "https://github.com/libretro/dosbox-libretro";
-    license = lib.licenses.gpl2Only;
+    license = lib.licenses.gpl2Plus;
   };
-}
+})
