From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] hawkeye: drop RUST_LOG workaround
Date: Tue, 22 Dec 2026 11:38:15 +0000
Message-ID: <605959.patch.c38673762bc6@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/c38673762bc69e244c996309b7f116b3761f3f53
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustPackage no longer exports an empty RUST_LOG.
---
 pkgs/by-name/ha/hawkeye/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ha/hawkeye/package.nix b/pkgs/by-name/ha/hawkeye/package.nix
index 091b570ebbc9..bfd88546fb62 100644
--- a/pkgs/by-name/ha/hawkeye/package.nix
+++ b/pkgs/by-name/ha/hawkeye/package.nix
@@ -22,8 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoBuildFlags = [ "--package=hawkeye" ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
-  logLevel = "warn";
-
   nativeCheckInputs = [
     gitMinimal
   ];
