From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] mago: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:53 +0000
Message-ID: <605228.patch.15462d119c4f@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/15462d119c4f4e0e92878bcc53e652bce3da72b8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mago/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 3dfa7c0042fd..e4568ce0b239 100644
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
+rustPlatform.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
   version = "1.66.3";
   __darwinAllowLocalNetworking = true;
