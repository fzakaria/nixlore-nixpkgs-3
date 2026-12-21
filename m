From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.14.1 -> 1.14.2
Date: Mon, 21 Dec 2026 21:16:05 +0000
Message-ID: <605717.patch.d6f4d9890fa9@nixpkgs.nixlore.dev>
In-Reply-To: <605717@nixpkgs.nixlore.dev>
References: <605717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605717/commits/d6f4d9890fa9efe14e32ca10fa1e719d4b9f3cff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frankenphp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index 27721c9da497..b0cebf581683 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.14.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PQo39S+oc35raF3P+jZwVWPKTsKFUKB7vnFMntMCkVc=";
+    hash = "sha256-j5q7uOqDi4esCknM70/FZG4tJin5PFTxabKDUmZxbwM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
   # frankenphp requires C code that would be removed with `go mod tidy`
   # https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-cXuJ+SBK8AidJ0yeHt/cVmrYPckM2x0xo/iesAx+vvY=";
+  vendorHash = "sha256-RiFCp8187A8IlGVibLdXuVwRgAkF/IE+wLrIZsySTxA=";
 
   buildInputs = [
     phpUnwrapped
