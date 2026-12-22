From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] rust-parallel: drop RUST_LOG workaround
Date: Tue, 22 Dec 2026 11:38:12 +0000
Message-ID: <605959.patch.02b4ddfc8fce@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/02b4ddfc8fce2f1d49b0f6fc1d7b06ce0ecc1fce
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustPackage no longer exports an empty RUST_LOG.
---
 pkgs/by-name/ru/rust-parallel/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
index 51d3fdd22986..e6e807135746 100644
--- a/pkgs/by-name/ru/rust-parallel/package.nix
+++ b/pkgs/by-name/ru/rust-parallel/package.nix
@@ -24,9 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkInputs = [ bashNonInteractive ];
 
-  # Some test require the output of tracing which for some reason hides info if RUST_LOG is set to "" which it is by default
-  logLevel = "info";
-
   preCheck = ''
     patchShebangs ./tests/dummy_shell.sh
   '';
