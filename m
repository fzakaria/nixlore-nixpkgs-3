From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] dawarich: enable strictDeps, structuredAttrs
Date: Thu, 26 Nov 2026 14:41:10 +0000
Message-ID: <593662.patch.802f3d3b7383@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/802f3d3b7383bef19406db2cc0b65e4ac1e56d9a
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144110.yKCzPNA_VR0V7GpjQKWoU2tsRVEjFtHMlFDPvZ6nxzc@z>

---
 pkgs/by-name/da/dawarich/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index 74d341e3b51b..cb83cc76c4d4 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -7,6 +7,7 @@
   defaultGemConfig,
   fetchFromGitHub,
   fetchNpmDeps,
+  bashNonInteractive,
   nixosTests,
   nodejs,
   npmHooks,
@@ -116,9 +117,12 @@ stdenv.mkDerivation (finalAttrs: {
     finalAttrs.dawarichGems.wrappedRuby
   ];
   buildInputs = [
+    bashNonInteractive
     finalAttrs.dawarichGems
   ];
 
+  strictDeps = true;
+
   buildPhase = ''
     runHook preBuild
 
@@ -166,6 +170,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = ./update.sh;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://github.com/Freika/dawarich/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "Self-hostable alternative to Google Location History (Google Maps Timeline)";
