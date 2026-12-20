From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] cuenv: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:55 +0000
Message-ID: <605228.patch.8f2c8d01ebae@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/8f2c8d01ebae7519483e17f2e19681928542c353
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cuenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cuenv/package.nix b/pkgs/by-name/cu/cuenv/package.nix
index b402721ca39f..f97d7f620a3b 100644
--- a/pkgs/by-name/cu/cuenv/package.nix
+++ b/pkgs/by-name/cu/cuenv/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPackages_1_100,
+  rustPlatform,
   fetchFromGitHub,
   pkg-config,
   sqlite,
@@ -17,7 +17,7 @@
   nix-update-script,
 }:
 
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cuenv";
   version = "0.94.0";
   __structuredAttrs = true;
