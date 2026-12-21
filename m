From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] qui: build the frontend with pnpm_12
Date: Mon, 21 Dec 2026 23:17:48 +0000
Message-ID: <605759.patch.503b38b17790@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/503b38b177908682b0fa8edcf4858a967fcf0a91
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231748.sjl8Ntcj6-28wFmkcgCC9BM1mkZ4neXpBfJObfZrE0A@z>

Assisted-by: OpenCode (Claude Opus 5.5)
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
