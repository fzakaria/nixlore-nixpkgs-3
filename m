From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] qui: build the frontend with pnpmBuildHook
Date: Mon, 21 Dec 2026 23:17:45 +0000
Message-ID: <605759.patch.599f1f79d163@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/599f1f79d1632a5862f7632dcaa3d2e4cf7f58a9
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231745.MSoIb0EkyYoB2wP3ZhGznNqDc4JH-oVH3DuosAnGQWI@z>

Assisted-by: OpenCode (Claude Opus 5.5)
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
