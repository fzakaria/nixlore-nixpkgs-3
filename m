From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-leptos: 0.3.11 -> 0.3.14
Date: Thu, 03 Dec 2026 08:14:34 +0000
Message-ID: <596969.patch.80e322cc15a0@nixpkgs.nixlore.dev>
In-Reply-To: <596969@nixpkgs.nixlore.dev>
References: <596969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596969/commits/80e322cc15a0ffd8370183fe7a90def6695acf7e
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/leptos-rs/cargo-leptos/compare/v0.3.11...v0.3.14

Changelog: https://github.com/leptos-rs/cargo-leptos/releases/tag/v0.3.14
---
 pkgs/by-name/ca/cargo-leptos/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
index a9f47be6d73b..3b9cfa4909f9 100644
--- a/pkgs/by-name/ca/cargo-leptos/package.nix
+++ b/pkgs/by-name/ca/cargo-leptos/package.nix
@@ -5,11 +5,12 @@
   rustPlatform,
   pkg-config,
   openssl,
+  aws-lc,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-leptos";
-  version = "0.3.11";
+  version = "0.3.14";
 
   __structuredAttrs = true;
 
@@ -17,14 +18,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "leptos-rs";
     repo = "cargo-leptos";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UxiV9nahz3Ir49pNr9hDC9FBikkeUHp7L4Rv9Cz8K4Q=";
+    hash = "sha256-nyT6F1lGrGb9MtoBGJFQHAnUziwQYT7vuMeXIWYw/ec=";
   };
 
-  cargoHash = "sha256-DHx9AdntHObn5cQCGE1U0pXcLI4E7tz4Z1S2HIrxTqQ=";
+  cargoHash = "sha256-+4SCPsiq2lctbKiKcrz5/yg26VZLbHK8df1Q3KzqcCA=";
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    aws-lc
+  ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     # Fix for C++ compiler version on darwin for wasm-opt
