From: "sebsgent" <sebsgent@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtl: 0.15.18 -> 0.15.19
Date: Tue, 22 Dec 2026 08:44:34 +0000
Message-ID: <605921.patch.d4270e47d75a@nixpkgs.nixlore.dev>
In-Reply-To: <605921@nixpkgs.nixlore.dev>
References: <605921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605921/commits/d4270e47d75a208735accaea0bdeba5502ae9fd4
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/rt/rtl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rt/rtl/package.nix b/pkgs/by-name/rt/rtl/package.nix
index 1a1ffee0c4b1..16d276aedde6 100644
--- a/pkgs/by-name/rt/rtl/package.nix
+++ b/pkgs/by-name/rt/rtl/package.nix
@@ -14,13 +14,13 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "rtl";
-  version = "0.15.18";
+  version = "0.15.19";
 
   src = fetchFromGitHub {
     owner = "Ride-The-Lightning";
     repo = "RTL";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2FrNrQX5s/EtBsk/D/XKZU3xosTI/COEJYXeSeoGhN4=";
+    hash = "sha256-9XooMaRwl4jrdpZxG6Cba6u0qUmatZcAn8q/WUB8sVg=";
 
     # Upstream's lockfile omits resolved URLs and integrity hashes for most dependencies.
     postFetch = ''
@@ -31,7 +31,7 @@ buildNpmPackage (finalAttrs: {
   # Match upstream's Docker image and its supported Node.js versions.
   nodejs = nodejs_24;
 
-  npmDepsHash = "sha256-QMPSOVDvK9pZwvxU1tj/IXh3Yc0Kgr12au/j2uTyvaY=";
+  npmDepsHash = "sha256-r/EvaYf5mWMTJ5/MEBX2FmaNlt2pYLHyXPO1df0P2YE=";
   # Some dependencies require Angular 21, while upstream still uses Angular 20.
   npmFlags = [ "--legacy-peer-deps" ];
   npmBuildScript = "buildfrontend";
