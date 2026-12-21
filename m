From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpac: build with ffmpeg 8
Date: Mon, 21 Dec 2026 12:03:17 +0000
Message-ID: <605478.patch.908c426a4ec1@nixpkgs.nixlore.dev>
In-Reply-To: <605478@nixpkgs.nixlore.dev>
References: <605478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605478/commits/908c426a4ec1f57963e34d732ca176b724356138
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

26.07.0 uses AVCodec.pix_fmts, which ffmpeg 9 removed, so the build
fails with withFfmpeg enabled. gpac-unstable keeps ffmpeg 9.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/gp/gpac/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 39bd65b5be4f..6121b59e8b55 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -10,6 +10,7 @@
   pkg-config,
   zlib,
   ffmpeg-headless,
+  ffmpeg_8-headless,
   freetype,
   libjpeg_turbo,
   libpng,
@@ -42,6 +43,8 @@
 let
   stable = rec {
     version = "26.07.0";
+    # 26.07.0 does not build against ffmpeg 9
+    ffmpeg = ffmpeg_8-headless;
     src = fetchFromGitHub {
       owner = "gpac";
       repo = "gpac";
@@ -86,6 +89,7 @@ let
     };
   };
   unstable = {
+    ffmpeg = ffmpeg-headless;
     version = "26.07.0-unstable-2026-12-17";
     src = fetchFromGitHub {
       owner = "gpac";
@@ -112,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     cctools
   ]
   ++ lib.optionals withFfmpeg [
-    ffmpeg-headless
+    channelToUse.ffmpeg
   ];
 
   # ref: https://wiki.gpac.io/Build/build/GPAC-Build-Guide-for-Linux/#gpac-easy-build-recommended-for-most-users
