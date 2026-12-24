From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] qui: build the frontend with pnpm_12
Date: Thu, 24 Dec 2026 09:41:04 +0000
Message-ID: <606832.patch.f7060d6332d1@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/f7060d6332d10cd07718e92f7fe1b6d3f1153d18
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094104.IGGu7tUwvmLOeTno3NLSUlPeekoMF2FWqhRjcVnpfqE@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 503b38b177908682b0fa8edcf4858a967fcf0a91)
---
 pkgs/by-name/qu/qui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index ee3ee28fdc54..cb98a2e3c5ae 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -8,13 +8,13 @@
   nodejs-slim_24,
   pnpmBuildHook,
   pnpmConfigHook,
-  pnpm_11,
+  pnpm_12,
   stdenvNoCC,
   versionCheckHook,
 }:
 let
   nodejs-slim = nodejs-slim_24;
-  pnpm = pnpm_11.override { inherit nodejs-slim; };
+  pnpm = pnpm_12.override { inherit nodejs-slim; };
 in
 buildGoModule (finalAttrs: {
   pname = "qui";
@@ -90,7 +90,7 @@ buildGoModule (finalAttrs: {
           ;
         inherit pnpm;
         fetcherVersion = 5;
-        hash = "sha256-O7r/cDmKxP5IiWmGk4vcFwXzPykwOFXpfDoACa/T0kE=";
+        hash = "sha256-VsJWmFEbAerhLVG9vSRr67vuUseR6I0pNW+5sJCfnv0=";
       };
 
       installPhase = ''
