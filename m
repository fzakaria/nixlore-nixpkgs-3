From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolldown: 1.5.1 -> 1.6.0
Date: Fri, 01 Jan 2027 01:14:21 +0000
Message-ID: <610012.patch.38f901703ce8@nixpkgs.nixlore.dev>
In-Reply-To: <610012@nixpkgs.nixlore.dev>
References: <610012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610012/commits/38f901703ce8cf4e2995e18bbf5583f41201ac68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolldown/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index bc2cb9314faa..cb25e2dd433c 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -11,7 +11,7 @@
   rustc,
   cmake,
   nix-update-script,
-  version ? "1.5.1",
+  version ? "1.6.0",
 }:
 let
   pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rolldown";
     repo = "rolldown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-COoGQHxrYAQorXrJyaIpmSqGbY9JMgYSCDfZM664rI8=";
+    hash = "sha256-nDwxHK3aWZhM9Jj0spBg3/L+Ct3z+qKMvkREyabKOwY=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "rolldown";
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-nrs4rnD/8crTiZF/TOVajrx0pWLrAqifOoDYuQWDFuw=";
+    hash = "sha256-VT9nkxi4k8O8yacUDIq4BzkBmYbJy1Tx1Ad/5cZQYG4=";
   };
   pnpmDeps = fetchPnpmDeps {
     pname = "rolldown";
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-iQWEi7cJlQyZQdFneedOwEDcmTdRg/RNK+PktanvYig=";
+    hash = "sha256-RW7oC2ZuYAfoY5WHHXZewSqAv9WELwQZHUEeFGhqv6k=";
   };
 
   # cmake is only needed for Rust build (mimalloc-sys), not for a top-level configure
