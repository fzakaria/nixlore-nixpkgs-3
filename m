From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] libetebase: drop SODIUM_USE_PKG_CONFIG
Date: Thu, 10 Dec 2026 21:06:10 +0000
Message-ID: <600497.patch.5557b130052e@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/5557b130052e0633e5a3fdb556345dedc9be59f7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is implicit in the cargo setup hook now.

(cherry picked from commit 7281f7e224caddac167acb1e46ce2aabf971248c)
---
 pkgs/by-name/li/libetebase/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
index 7971c37d2c3b..36c513c74668 100644
--- a/pkgs/by-name/li/libetebase/package.nix
+++ b/pkgs/by-name/li/libetebase/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ZLQFERi38+0SUxWaYAL4AepgVuAQKo9pxjcMkzA55BM=";
 
-  env.SODIUM_USE_PKG_CONFIG = true;
-
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
