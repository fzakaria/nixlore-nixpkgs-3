From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 3.3.0 -> 3.4.0
Date: Thu, 24 Dec 2026 15:34:44 +0000
Message-ID: <606955.patch.00c8d016883f@nixpkgs.nixlore.dev>
In-Reply-To: <606955@nixpkgs.nixlore.dev>
References: <606955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606955/commits/00c8d016883fd17cefcff87cc098d1a521c93f4f
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/pocket-id/pocket-id/compare/v3.3.0...v3.4.0
* changelog: https://github.com/pocket-id/pocket-id/releases/tag/v3.4.0
---
 pkgs/by-name/po/pocket-id/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 1afbc751360b..0997b1abf19a 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -12,21 +12,24 @@
   nix-update-script,
   versionCheckHook,
 }:
+let
+  pnpm = pnpm_12;
+in
 buildGoModule (finalAttrs: {
   pname = "pocket-id";
-  version = "3.3.0";
+  version = "3.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MnPGHA2r0hifMYyAj2LlxpD7sQFH0qXLlYfhSDROr+g=";
+    hash = "sha256-U9EaHNtjiY25Dt13w+s7jwiRQeNMVMj/MrO7WIYcQrM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  vendorHash = "sha256-MfydEzjaIE3rJqMdesSoHb8lxBrSeHndI+Jt+mf4+xg=";
+  vendorHash = "sha256-48uJT2wPJ+X2hfMjYcRc60HIR9sS9tafnPw0WO5vdgA=";
 
   subPackages = [ "cmd" ];
 
@@ -71,13 +74,13 @@ buildGoModule (finalAttrs: {
       nodejs
       pnpmConfigHook
       pnpmBuildHook
-      pnpm_12
+      pnpm
     ];
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
-      pnpm = pnpm_12;
+      inherit pnpm;
       fetcherVersion = 5;
-      hash = "sha256-zfqQ2ZG5qeV6i61FNauwB5k+4OdTkmxm13lPDv256k8=";
+      hash = "sha256-apIcEmieWVUK64DyeubT+OrVf2J4rbnVO/uVqPoZUYE=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";
