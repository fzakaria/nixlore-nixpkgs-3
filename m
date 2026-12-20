From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] readest: drop redundant OpenGL search paths
Date: Sun, 20 Dec 2026 01:29:13 +0000
Message-ID: <604890.patch.0da169e3c73a@nixpkgs.nixlore.dev>
In-Reply-To: <604890@nixpkgs.nixlore.dev>
References: <604890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604890/commits/0da169e3c73a0931233b43491d05ef92b0f9334d
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220012913.gIeR78TvrEC5JhIPYKJs0P-V8RLkarkZ8_f1mRRzh58@z>

CEF finds libGL through the RUNPATH of libcef.so. libglvnd sets the
driver search path on libGLX.so, so neither directory needs to be
added to LD_LIBRARY_PATH.

Drop autoAddDriverRunpath as well. It only patches Readest’s own
output, while CEF and libGLX are separate derivations.
---
 pkgs/by-name/re/readest/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 867bb9b51ace..dc0cd103a3d7 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -1,15 +1,12 @@
 {
   lib,
-  addDriverRunpath,
   alsa-lib,
-  autoAddDriverRunpath,
   autoPatchelfHook,
   cargo-tauri,
   cef-binary,
   fetchFromGitHub,
   fetchPnpmDeps,
   gtk3,
-  libGL,
   libpulseaudio,
   librsvg,
   libx11,
@@ -108,7 +105,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    autoAddDriverRunpath
     autoPatchelfHook
     cargo-tauri.hook
     nodejs
@@ -167,15 +163,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # The opener plugin uses xdg-open to launch the browser for OAuth.
       --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
 
-      # CEF dlopens PulseAudio; ANGLE needs libGL and GPU drivers.
-      # Provide search paths for loads originating in the separate CEF libraries.
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          addDriverRunpath.driverLink
-          libGL
-          libpulseaudio
-        ]
-      }"
+      # CEF dlopens PulseAudio.
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpulseaudio ]}"
     )
   '';
 
