From: "Romain Gautier" <mail@romain.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frankenphp: 1.14.2 -> 1.14.3
Date: Wed, 30 Dec 2026 08:02:46 +0000
Message-ID: <609330.patch.ac8957519ddd@nixpkgs.nixlore.dev>
In-Reply-To: <609330@nixpkgs.nixlore.dev>
References: <609330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609330/commits/ac8957519ddd9305a615128acd7d9ca500e42656
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/php/frankenphp/releases/tag/v1.14.3

Fixes GHSA-rfxm-m5vr-5j49
Fixes GHSA-r5c7-jf6w-mgx6
Fixes GHSA-73h6-mgvj-fg8v
Fixes GHSA-qvv6-x7vg-cj95
Fixes GHSA-gvm3-m7rw-gpvq
Fixes GHSA-7hvr-6rhf-jcf9
Fixes GHSA-232x-8crf-5xq4
---
 pkgs/by-name/fr/frankenphp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index b0cebf581683..d924b9bd0021 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -30,13 +30,13 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "frankenphp";
-  version = "1.14.2";
+  version = "1.14.3";
 
   src = fetchFromGitHub {
     owner = "php";
     repo = "frankenphp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j5q7uOqDi4esCknM70/FZG4tJin5PFTxabKDUmZxbwM=";
+    hash = "sha256-lQqdLVQF21J5WjK/T8tO8FABi8vWwkt8Neg/1mDoi04=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/caddy";
@@ -44,7 +44,7 @@ buildGo127Module (finalAttrs: {
   # frankenphp requires C code that would be removed with `go mod tidy`
   # https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-RiFCp8187A8IlGVibLdXuVwRgAkF/IE+wLrIZsySTxA=";
+  vendorHash = "sha256-EXBlPhkctApmFSife9vDa2v4NazLOKqa/tgtZb75gz8=";
 
   buildInputs = [
     phpUnwrapped
