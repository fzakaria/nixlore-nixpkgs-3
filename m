From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stb: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 15:56:18 +0000
Message-ID: <595633.patch.369403ec0f8e@nixpkgs.nixlore.dev>
In-Reply-To: <595633@nixpkgs.nixlore.dev>
References: <595633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595633/commits/369403ec0f8ead090ef5612889d51c2d9afd3a30
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/st/stb/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stb/package.nix b/pkgs/by-name/st/stb/package.nix
index cd3e8b268a66..889195b69820 100644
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
@@ -43,17 +47,20 @@ stdenv.mkDerivation (finalAttrs: {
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
+    license = with lib.licenses; OR [
       mit
-      # OR
       unlicense
     ];
     platforms = lib.platforms.all;
     maintainers = [ ];
+    pkgConfigModules = [ "stb" ];
   };
 })
