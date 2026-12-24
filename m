From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-apple-macros: 1.4.1 -> 1.5.0
Date: Thu, 24 Dec 2026 06:03:42 +0000
Message-ID: <606792.patch.9d96c6585d9e@nixpkgs.nixlore.dev>
In-Reply-To: <606792@nixpkgs.nixlore.dev>
References: <606792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606792/commits/9d96c6585d9e1bbb382de1f654638fa3a90935c7
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/op/open-apple-macros/package.nix | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-apple-macros/package.nix b/pkgs/by-name/op/open-apple-macros/package.nix
index 6b815a919106..701018fa5780 100644
--- a/pkgs/by-name/op/open-apple-macros/package.nix
+++ b/pkgs/by-name/op/open-apple-macros/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   fetchSwiftPMDeps,
   jq,
+  nix-update-script,
   stdenv,
   swift,
   swiftpm,
@@ -10,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-apple-macros";
-  version = "1.4.1";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "xtool-org";
     repo = "OpenAppleMacros";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dfBuRYhfGhQw49OTSC5r3fGM+kdp37+fVfH1kkaDzfg=";
+    hash = "sha256-DJ3Eqcc8nLYww+m5teAgaEWYZWRsI3GYI5dnSf7XRqE=";
   };
 
   strictDeps = true;
@@ -51,12 +52,26 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru = {
+    # nix-update does not detect SwiftPM dependencies automatically
+    swiftpmVendor = finalAttrs.swiftpmDeps.vendorStaging;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--custom-dep"
+        "swiftpmVendor"
+      ];
+    };
+  };
+
   meta = {
     homepage = "https://github.com/xtool-org/OpenAppleMacros";
     changelog = "https://github.com/xtool-org/OpenAppleMacros/releases/tag/${finalAttrs.src.tag}";
     description = "Open source reimplementation of Xcode-only Swift macros";
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
-    license = lib.licenses.mit;
+    license = lib.licenses.AND [
+      lib.licenses.mit
+      lib.licenses.asl20 # vendored FoundationMacros
+    ];
     teams = [ lib.teams.swift ];
   };
 })
