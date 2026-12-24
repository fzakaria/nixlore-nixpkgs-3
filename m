From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] age-plugin-tpm: add passthru.updateScript
Date: Thu, 24 Dec 2026 09:42:01 +0000
Message-ID: <606832.patch.88d4edd17eeb@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/88d4edd17eeb88cbbcf827a1ab0f81bdc80f7b69
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094201.-XXkKXBy8aAevNaowi_-aPkUrB9aN3DYgYuj7a_WIxA@z>

(cherry picked from commit 5840b44c7764124f2530e116c9db841a5b622b8f)
---
 pkgs/by-name/ag/age-plugin-tpm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
index c21d35d83c14..f354e695d26f 100644
--- a/pkgs/by-name/ag/age-plugin-tpm/package.nix
+++ b/pkgs/by-name/ag/age-plugin-tpm/package.nix
@@ -7,6 +7,7 @@
   openssl,
   age,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -44,6 +45,7 @@ buildGoModule (finalAttrs: {
     encrypt = callPackage ./tests/encrypt.nix { };
     decrypt = nixosTests.age-plugin-tpm-decrypt;
   };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "TPM 2.0 plugin for age (This software is experimental, use it at your own risk)";
