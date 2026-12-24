From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] qui: build the frontend with pnpmBuildHook
Date: Thu, 24 Dec 2026 09:40:59 +0000
Message-ID: <606832.patch.56e35a4ae574@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/56e35a4ae5747f5d0cca592df6cab8b82293fcc0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094059.RCDC6vgJ4St1D6gmcOZgeetbGrFhykTKafzuDe1C5S8@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 599f1f79d1632a5862f7632dcaa3d2e4cf7f58a9)
---
 pkgs/by-name/qu/qui/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 0ac44d938abf..20d612273952 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -6,6 +6,7 @@
   nix-update-script,
   nixosTests,
   nodejs,
+  pnpmBuildHook,
   pnpmConfigHook,
   pnpm_11,
   stdenvNoCC,
@@ -69,6 +70,7 @@ buildGoModule (finalAttrs: {
 
       nativeBuildInputs = [
         nodejs
+        pnpmBuildHook
         pnpmConfigHook
         pnpm_11
       ];
@@ -87,12 +89,10 @@ buildGoModule (finalAttrs: {
         hash = "sha256-8cJSVX/9PISOxoPgWChzj8vm/NSzbBsTZEc7t//Ue7g=";
       };
 
-      postBuild = ''
-        pnpm run build
-      '';
-
       installPhase = ''
+        runHook preInstall
         cp -r dist "$out"
+        runHook postInstall
       '';
     });
   };
