From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolldown: 1.4.0 -> 1.5.1
Date: Sat, 19 Dec 2026 16:53:28 +0000
Message-ID: <604726.patch.bd7dea5e6bb7@nixpkgs.nixlore.dev>
In-Reply-To: <604726@nixpkgs.nixlore.dev>
References: <604726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604726/commits/bd7dea5e6bb7d09d88f0e56c6aef621f0389b0ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolldown/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index c69b511dd983..bc2cb9314faa 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -11,7 +11,7 @@
   rustc,
   cmake,
   nix-update-script,
-  version ? "1.4.0",
+  version ? "1.5.1",
 }:
 let
   pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rolldown";
     repo = "rolldown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BjTENvkwRuS1SZmOmJOp9jIt1aAl+xsTBMkHivtqn3Q=";
+    hash = "sha256-COoGQHxrYAQorXrJyaIpmSqGbY9JMgYSCDfZM664rI8=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "rolldown";
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-mgoKYwjs0knidcUfV4GEe0DZsZvivh8O6+arwzmZqh8=";
+    hash = "sha256-nrs4rnD/8crTiZF/TOVajrx0pWLrAqifOoDYuQWDFuw=";
   };
   pnpmDeps = fetchPnpmDeps {
     pname = "rolldown";
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-af5xqEjU+OkR35UaYrp9wlq6YnU5XY6/C2zINeL1i+c=";
+    hash = "sha256-iQWEi7cJlQyZQdFneedOwEDcmTdRg/RNK+PktanvYig=";
   };
 
   # cmake is only needed for Rust build (mimalloc-sys), not for a top-level configure
