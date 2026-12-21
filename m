From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpac: move ffmpeg to buildInputs
Date: Mon, 21 Dec 2026 12:03:18 +0000
Message-ID: <605478.patch.73f2da0a6dda@nixpkgs.nixlore.dev>
In-Reply-To: <605478@nixpkgs.nixlore.dev>
References: <605478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605478/commits/73f2da0a6ddaae4b72f82a58616f5275d617d8ff
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgpac links against the ffmpeg libraries.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/gp/gpac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpac/package.nix b/pkgs/by-name/gp/gpac/package.nix
index 6121b59e8b55..31198e9b5c0e 100644
--- a/pkgs/by-name/gp/gpac/package.nix
+++ b/pkgs/by-name/gp/gpac/package.nix
@@ -114,15 +114,15 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
-  ]
-  ++ lib.optionals withFfmpeg [
-    channelToUse.ffmpeg
   ];
 
   # ref: https://wiki.gpac.io/Build/build/GPAC-Build-Guide-for-Linux/#gpac-easy-build-recommended-for-most-users
   buildInputs = [
     zlib
   ]
+  ++ lib.optionals withFfmpeg [
+    channelToUse.ffmpeg
+  ]
   ++ lib.optionals withFullDeps [
     freetype
     libjpeg_turbo
