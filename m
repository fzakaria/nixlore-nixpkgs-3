From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bstone: load openal from store path
Date: Thu, 19 Nov 2026 15:01:35 +0000
Message-ID: <590489.patch.410966e59da4@nixpkgs.nixlore.dev>
In-Reply-To: <590489@nixpkgs.nixlore.dev>
References: <590489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590489/commits/410966e59da472e181532bbbe2a2d05b2e0910b4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119150135.lL3wrEfRUG9FLxHy_fWAgJcdcFPMWqkyUTPS-qT0f4I@z>

---
 pkgs/by-name/bs/bstone/package.nix | 28 +++++++++++-----------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/bs/bstone/package.nix b/pkgs/by-name/bs/bstone/package.nix
index 373340fb052a..7d671bc2eed0 100644
--- a/pkgs/by-name/bs/bstone/package.nix
+++ b/pkgs/by-name/bs/bstone/package.nix
@@ -3,10 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  makeWrapper,
-  sdl2-compat,
-  vulkan-loader,
   openal,
+  sdl2-compat,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,12 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8ifvHNf+vUtoffxghMwFXpGuarMEEBF+bkSbE4M9zf0=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-  ];
+  # dlopen'd
+  postPatch = ''
+    substituteInPlace src/bstone/src/bstone_oal_audio_mixer.cpp \
+      --replace-fail '"libopenal.so"' '"${lib.getLib openal}/lib/libopenal${stdenv.hostPlatform.extensions.sharedLibrary}"'
+  '';
+
+  nativeBuildInputs = [ cmake ];
 
   buildInputs = [
+    openal
     sdl2-compat
   ];
 
@@ -36,26 +38,18 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/{bin,share/bibendovsky/bstone}
     mv $out/bstone $out/bin
     mv $out/*.txt $out/share/bibendovsky/bstone
-
-    wrapProgram $out/bin/bstone \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          openal
-          vulkan-loader
-        ]
-      }
   '';
 
   meta = {
     description = "Unofficial source port for the Blake Stone series";
     homepage = "https://bibendovsky.github.io/bstone";
-    changelog = "https://github.com/bibendovsky/bstone/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/bibendovsky/bstone/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       gpl2Plus # Original game source code
       mit # BStone
     ];
     maintainers = with lib.maintainers; [ keenanweaver ];
-    mainProgram = "bstone";
     platforms = lib.platforms.linux; # TODO: macOS / Darwin support
+    mainProgram = "bstone";
   };
 })
