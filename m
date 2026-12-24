From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] qui: sort inputs
Date: Thu, 24 Dec 2026 09:40:57 +0000
Message-ID: <606832.patch.d3e6ff68d70e@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/d3e6ff68d70effbf400ef286209231008387e763
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094057.i4upkVzifN661xWOyGXN5imCqc9Oe-EMIFMM2WR2i8k@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit eb8664d6b44a7169ad7cacc30e1321b6d57a37ef)
---
 pkgs/by-name/qu/qui/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index e64dcee154c5..9007a7a68824 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -1,14 +1,14 @@
 {
-  lib,
   buildGoModule,
   fetchFromGitHub,
-  stdenvNoCC,
-  nixosTests,
+  fetchPnpmDeps,
+  lib,
   nix-update-script,
+  nixosTests,
   nodejs,
-  pnpm_11,
-  fetchPnpmDeps,
   pnpmConfigHook,
+  pnpm_11,
+  stdenvNoCC,
   versionCheckHook,
 }:
 buildGoModule (finalAttrs: {
