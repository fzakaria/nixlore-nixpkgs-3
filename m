From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taradino: 20261129 -> 20261220
Date: Tue, 22 Dec 2026 12:58:41 +0000
Message-ID: <605977.patch.dffef4f44e1f@nixpkgs.nixlore.dev>
In-Reply-To: <605977@nixpkgs.nixlore.dev>
References: <605977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605977/commits/dffef4f44e1f21bf152a77958c0fa1daf23e29e5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ta/taradino/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ta/taradino/package.nix b/pkgs/by-name/ta/taradino/package.nix
index 61ee42ba3ae0..bebe8ad21e9f 100644
--- a/pkgs/by-name/ta/taradino/package.nix
+++ b/pkgs/by-name/ta/taradino/package.nix
@@ -5,36 +5,46 @@
   nix-update-script,
   ninja,
   cmake,
-  SDL2,
-  SDL2_mixer,
+  fluidsynth,
+  libsndfile,
+  pkg-config,
+  sdl3,
+  soundfont-fluid,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "taradino";
-  version = "20261129";
+  version = "20261220";
 
   src = fetchFromGitHub {
     owner = "fabiangreffrath";
     repo = "taradino";
     tag = finalAttrs.version;
-    hash = "sha256-Cbe/fLIPxhZ0E9XVmtLuyv+7j4iw1mbzy7O7Qgk6dcE=";
+    hash = "sha256-iuWSmc0i/qy0lNH2mevHbMNXARdWQwiN2wSWE/J6kls=";
   };
 
+  postPatch = ''
+    substituteInPlace rott/fluidmusic.c \
+      --replace-fail "/usr/share/sounds/sf2" "${soundfont-fluid}/share/soundfonts"
+  '';
+
   strictDeps = true;
   __structuredAttrs = true;
   nativeBuildInputs = [
     cmake
     ninja
+    pkg-config
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_mixer
+    fluidsynth
+    libsndfile
+    sdl3
   ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "SDL2 port of Rise of the Triad";
+    description = "SDL3 port of Rise of the Triad";
     mainProgram = "taradino";
     homepage = "https://github.com/fabiangreffrath/taradino";
     license = with lib.licenses; [ gpl2Plus ];
