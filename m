From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 3.5.0 -> 3.6.0
Date: Thu, 31 Dec 2026 03:43:36 +0000
Message-ID: <609701.patch.25282244919e@nixpkgs.nixlore.dev>
In-Reply-To: <609701@nixpkgs.nixlore.dev>
References: <609701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609701/commits/25282244919e968b1b860b740b1225d2678abc39
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/pocket-id/pocket-id/compare/v3.5.0...v3.6.0
* changelog: https://github.com/pocket-id/pocket-id/releases/tag/v3.6.0
---
 pkgs/by-name/po/pocket-id/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 8253daecd49e..9c077b1fb826 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -17,19 +17,19 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "pocket-id";
-  version = "3.5.0";
+  version = "3.6.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lP2KVomZYkLdNTrDRU3xN5bz6UsL+KFmmjN9/pGz6lw=";
+    hash = "sha256-WBorqH0+x0Fd3uMkM7RD0or8lY/+3M8IOq4k22Mi4iE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  vendorHash = "sha256-Y2LGBkVdcChKnMng1TaGL/OjVuK+FxQR/S40a8Ug/GE=";
+  vendorHash = "sha256-kgZpZp3X7Qf/zqcGXqx/BVzq84m0Rlte0QnBD0priwA=";
 
   subPackages = [ "cmd" ];
 
@@ -80,7 +80,7 @@ buildGoModule (finalAttrs: {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 5;
-      hash = "sha256-apIcEmieWVUK64DyeubT+OrVf2J4rbnVO/uVqPoZUYE=";
+      hash = "sha256-mxjJwOjUAp3Y7rMFG2QD2YAVtoDzzBI0eoFLHBELS98=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";
