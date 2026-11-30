From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stb: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 15:56:18 +0000
Message-ID: <595633.patch.04afcbf2f372@nixpkgs.nixlore.dev>
In-Reply-To: <595633@nixpkgs.nixlore.dev>
References: <595633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595633/commits/04afcbf2f3728cab495779c83c0186a21ddce858
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/stb/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index cd3e8b268a66..8e29f890ceaa 100644
--- a/pkgs/by-name/st/stb/package.nix
+++ b/pkgs/by-name/st/stb/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  testers,
   copyPkgconfigItems,
   makePkgconfigItem,
   unstableGitUpdater,
@@ -35,6 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/include/stb
@@ -43,17 +47,22 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
 
   meta = {
     description = "Single-file public domain libraries for C/C++";
     homepage = "https://github.com/nothings/stb";
-    license = with lib.licenses; [
-      mit
-      # OR
-      unlicense
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        unlicense
+      ];
     platforms = lib.platforms.all;
     maintainers = [ ];
+    pkgConfigModules = [ "stb" ];
   };
 })
