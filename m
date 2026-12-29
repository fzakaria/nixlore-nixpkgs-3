From: "MrTipson" <mr@tipson.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: use finalAttrs when propagating cargoPatches
Date: Tue, 29 Dec 2026 22:27:11 +0000
Message-ID: <609174.patch.c72a9a34bbb6@nixpkgs.nixlore.dev>
In-Reply-To: <609174@nixpkgs.nixlore.dev>
References: <609174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609174/commits/c72a9a34bbb681ea7f879a87f241426488567aa1
X-GitHub-Login: MrTipson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 4239fac61b13..fe24f5d3c7dc 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -118,7 +118,7 @@ lib.extendMkDerivation {
             ] finalAttrs
             // {
               ${if cargoDepsName != null then "name" else null} = cargoDepsName;
-              patches = cargoPatches;
+              patches = finalAttrs.cargoPatches or [];
               hash = finalAttrs.cargoHash;
             }
             // depsExtraArgs
@@ -158,7 +158,7 @@ lib.extendMkDerivation {
 
       buildInputs = buildInputs ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
 
-      patches = cargoPatches ++ patches;
+      patches = (finalAttrs.cargoPatches or []) ++ patches;
 
       configurePhase =
         args.configurePhase or ''
