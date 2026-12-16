From: "TheBadFella" <19318225+TheBadFella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pinchflat-ngx: use ffmpeg-headless
Date: Wed, 16 Dec 2026 02:06:54 +0000
Message-ID: <603031.patch.e346f59ccf41@nixpkgs.nixlore.dev>
In-Reply-To: <603031@nixpkgs.nixlore.dev>
References: <603031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603031/commits/e346f59ccf41c701a2ee1fefb210f8f855cd36cc
X-GitHub-Login: TheBadFella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216020654.HuFlR8qehPqpTZtS4uAADcGC3XjUD97CKq6Ox9zw2qo@z>

Assisted-by: OpenAI Codex (GPT-6.2-Sol)
---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index f727bc8f298d..1b3e7975a132 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -4,7 +4,7 @@
   esbuild,
   fetchFromGitHub,
   fetchYarnDeps,
-  ffmpeg,
+  ffmpeg-headless,
   fixup-yarn-lock,
   lib,
   nix-update-script,
@@ -78,7 +78,7 @@ beamPackages.mixRelease rec {
     wrapProgram $out/bin/pinchflat --prefix PATH : ${
       lib.makeBinPath [
         apprise
-        ffmpeg
+        ffmpeg-headless
         yt-dlp
       ]
     }
