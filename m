From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Sun, 20 Dec 2026 21:27:45 +0000
Message-ID: <605225.patch.d1b2b3445fd1@nixpkgs.nixlore.dev>
In-Reply-To: <605225@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225/commits/d1b2b3445fd1ad52487f0f916e3b781123ea171c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dani-garcia/vaultwarden/compare/1.37.5...1.38.0

Changelog: https://github.com/dani-garcia/vaultwarden/releases/tag/1.38.0
---
 pkgs/by-name/va/vaultwarden/package.nix  | 6 +++---
 pkgs/by-name/va/vaultwarden/webvault.nix | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
index 9506e779fe8c..a1c91eb5f524 100644
--- a/pkgs/by-name/va/vaultwarden/package.nix
+++ b/pkgs/by-name/va/vaultwarden/package.nix
@@ -21,16 +21,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vaultwarden";
-  version = "1.37.5";
+  version = "1.38.0";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "vaultwarden";
     tag = finalAttrs.version;
-    hash = "sha256-7r4vTThc98coMIOxPA61X/A8pLiAfPVJxJlWQY8yELw=";
+    hash = "sha256-zjAPuUouwPKx/EhV90UmYSUEaGHbk0I2NS43PqWOqEY=";
   };
 
-  cargoHash = "sha256-onyxPAt3bVsF9Zj0Z+rnXoUA0NQLabYxxGqzhnVHz/E=";
+  cargoHash = "sha256-Rb3S3BsrcKqHijFr/aYTcpzMRPnqFgCdbO8Df/Czzys=";
 
   # used for "Server Installed" version in admin panel
   env.VW_VERSION = finalAttrs.version;
diff --git a/pkgs/by-name/va/vaultwarden/webvault.nix b/pkgs/by-name/va/vaultwarden/webvault.nix
index 6e4bf17502e4..78ec2535c93f 100644
--- a/pkgs/by-name/va/vaultwarden/webvault.nix
+++ b/pkgs/by-name/va/vaultwarden/webvault.nix
@@ -10,13 +10,13 @@
 
 buildNpmPackage rec {
   pname = "vaultwarden-webvault";
-  version = "2026.10.1+0";
+  version = "2026.10.0+1";
 
   src = fetchFromGitHub {
     owner = "vaultwarden";
     repo = "vw_web_builds";
     tag = "v${version}";
-    hash = "sha256-xsWCHYCfzpSXs0QyiUl3BDoKXE/Wy1X+ed5jtmuVWlU=";
+    hash = "sha256-Xd/YX20zVqdd8GvMQAlCPYUhKXrM+NFEewctrCusLhE=";
   };
 
   npmDepsFetcherVersion = 2;
