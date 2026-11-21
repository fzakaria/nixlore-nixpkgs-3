From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] pinchflat-ngx: use beamMinimal
Date: Sat, 21 Nov 2026 12:31:27 +0000
Message-ID: <591265.patch.e9639fed96e3@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/e9639fed96e36f3723e1fca3ddc2567181a6eed2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinchflat-ngx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinchflat-ngx/package.nix b/pkgs/by-name/pi/pinchflat-ngx/package.nix
index 1b3e7975a132..2c261f9085b7 100644
--- a/pkgs/by-name/pi/pinchflat-ngx/package.nix
+++ b/pkgs/by-name/pi/pinchflat-ngx/package.nix
@@ -1,6 +1,6 @@
 {
   apprise,
-  beam29Packages,
+  beamMinimal29Packages,
   esbuild,
   fetchFromGitHub,
   fetchYarnDeps,
@@ -16,7 +16,7 @@
   yt-dlp,
 }:
 let
-  beamPackages = beam29Packages.overrideScope (final: _: { elixir = final.elixir_1_20; });
+  beamPackages = beamMinimal29Packages.overrideScope (final: _: { elixir = final.elixir_1_20; });
 in
 beamPackages.mixRelease rec {
   pname = "pinchflat-ngx";
