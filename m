From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] qui: build the frontend with nodejs-slim_24
Date: Thu, 24 Dec 2026 09:41:03 +0000
Message-ID: <606832.patch.0f3f4ae10fd1@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/0f3f4ae10fd1b8c6ff506d9ceca1961c6648c511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094103.esy_166PxLF6XY0xt3wkvn7EDJbPY81Gut8we31qWKU@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit ed30ffe2532b23dd032d7c362a0d6d146c7f4254)
---
 pkgs/by-name/qu/qui/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index b8d2fabb45a2..ee3ee28fdc54 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -5,13 +5,17 @@
   lib,
   nix-update-script,
   nixosTests,
-  nodejs,
+  nodejs-slim_24,
   pnpmBuildHook,
   pnpmConfigHook,
   pnpm_11,
   stdenvNoCC,
   versionCheckHook,
 }:
+let
+  nodejs-slim = nodejs-slim_24;
+  pnpm = pnpm_11.override { inherit nodejs-slim; };
+in
 buildGoModule (finalAttrs: {
   pname = "qui";
   version = "1.39.0";
@@ -69,10 +73,10 @@ buildGoModule (finalAttrs: {
       inherit (finalAttrs) src version;
 
       nativeBuildInputs = [
-        nodejs
+        nodejs-slim
+        pnpm
         pnpmBuildHook
         pnpmConfigHook
-        pnpm_11
       ];
 
       sourceRoot = "${finalAttrs'.src.name}/web";
@@ -84,7 +88,7 @@ buildGoModule (finalAttrs: {
           src
           sourceRoot
           ;
-        pnpm = pnpm_11;
+        inherit pnpm;
         fetcherVersion = 5;
         hash = "sha256-O7r/cDmKxP5IiWmGk4vcFwXzPykwOFXpfDoACa/T0kE=";
       };
