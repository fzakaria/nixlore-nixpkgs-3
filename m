From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neothesia: fix build by pinning ffmpeg_8
Date: Tue, 29 Dec 2026 01:39:24 +0000
Message-ID: <608770.patch.5ec6fff03cde@nixpkgs.nixlore.dev>
In-Reply-To: <608770@nixpkgs.nixlore.dev>
References: <608770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608770/commits/5ec6fff03cded5bd65bb74b12b4bc0cbb13d1694
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ne/neothesia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 79ff7c14871f..217c7a723966 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   lib,
   stdenv,
-  ffmpeg,
+  ffmpeg_8,
   pkg-config,
   alsa-lib,
   wayland,
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_8 # ffmpeg-sys-next 9.0.0 does not support ffmpeg 9.1
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
