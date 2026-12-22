From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] flutter_rust_bridge_codegen: drop RUST_LOG workaround
Date: Tue, 22 Dec 2026 11:38:16 +0000
Message-ID: <605959.patch.f58acb36078d@nixpkgs.nixlore.dev>
In-Reply-To: <605959@nixpkgs.nixlore.dev>
References: <605959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605959/commits/f58acb36078d4d22ced5aceb2b2ea24d0f5f3fb3
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildRustPackage no longer exports an empty RUST_LOG.
---
 pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
index 0f07eb062fb5..b30560253cc2 100644
--- a/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
+++ b/pkgs/by-name/fl/flutter_rust_bridge_codegen/package.nix
@@ -30,8 +30,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # needed to get tests running
   nativeBuildInputs = [ cargo-expand ];
 
-  # needed to run text (see https://github.com/fzyzcjy/flutter_rust_bridge/blob/ae970bfafdf80b9eb283a2167b972fb2e6504511/frb_codegen/src/library/utils/logs.rs#L43)
-  logLevel = "debug";
   checkFlags = [
     # Disabled because these tests need a different version of anyhow than the package itself
     "--skip=tests::test_execute_generate_on_frb_example_dart_minimal"
