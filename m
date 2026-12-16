From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] mago: unpin rustPackages_1_100
Date: Wed, 16 Dec 2026 19:03:10 +0000
Message-ID: <603347.patch.ecc14ec1b0e4@nixpkgs.nixlore.dev>
In-Reply-To: <603347@nixpkgs.nixlore.dev>
References: <603347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603347/commits/ecc14ec1b0e43c23e8879779b71e7afc4cd46024
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mago/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 3dfa7c0042fd..1be0d238e01e 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  rustPackages_1_100,
+  rustPlatform,
   fetchFromGitHub,
   gitMinimal,
   installShellFiles,
@@ -11,7 +11,7 @@
   versionCheckHook,
 }:
 
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
   version = "1.66.3";
   __darwinAllowLocalNetworking = true;
