From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] twitch-tui: unpin rustPackages_1_100
Date: Wed, 16 Dec 2026 19:03:13 +0000
Message-ID: <603347.patch.2cd093d17cfb@nixpkgs.nixlore.dev>
In-Reply-To: <603347@nixpkgs.nixlore.dev>
References: <603347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603347/commits/2cd093d17cfb362bbe67a256300418f2863ed4ba
X-GitHub-Login: r-ryantm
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
 
