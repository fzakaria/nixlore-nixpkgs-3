From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] twitch-tui: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:56 +0000
Message-ID: <605228.patch.c2ba837c2c0c@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/c2ba837c2c0c8027139b7b8fe4cbff657abbf09a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-tui/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
index 5dd0acd2f458..3754c7919423 100644
--- a/pkgs/by-name/tw/twitch-tui/package.nix
+++ b/pkgs/by-name/tw/twitch-tui/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  rustPackages_1_100,
+  rustPlatform,
   nix-update-script,
   pkg-config,
   openssl,
 }:
 
-# Requires Rust 1.100, switch back to rustPlatform when it is the default
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "twitch-tui";
   version = "3.0.3";
 
