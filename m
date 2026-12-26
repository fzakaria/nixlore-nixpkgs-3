From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: use nodejs instead of nodejs_26
Date: Sat, 26 Dec 2026 15:22:15 +0000
Message-ID: <607671.patch.4f6869eedb9a@nixpkgs.nixlore.dev>
In-Reply-To: <607671@nixpkgs.nixlore.dev>
References: <607671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607671/commits/4f6869eedb9ae8aa22409a13d320764908742c10
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We changed to Node 26 due to Node 24 failing to start on RISC-V.
This has been fixed in Node 24.23.0, so we can revert it now.
---
 pkgs/by-name/um/umami/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 719631f02ec5..59a443f09998 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -7,7 +7,7 @@
   inter,
   makeWrapper,
   nixosTests,
-  nodejs_26,
+  nodejs,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -23,7 +23,6 @@
 }:
 let
   pnpm = pnpm_12;
-  nodejs = nodejs_26;
 
   sources = lib.importJSON ./sources.json;
 
