From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pocket-id: 2.19.3 -> 3.2.0
Date: Fri, 11 Dec 2026 18:59:34 +0000
Message-ID: <600960.patch.77306c1c5248@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960/commits/77306c1c5248ad867403f85aa8ad34e4ce28fd0a
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 8e0ca13feeb1..91585aa19083 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   stdenvNoCC,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpmBuildHook,
@@ -14,22 +14,22 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pocket-id";
-  version = "2.19.3";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OUMV3F9exAEQEJYndv1aToncDaMQ0ILck7RF3gBM63g=";
+    hash = "sha256-yOCAb7bWNqfNTLtPEGZEN5Ul50SPbgPkHmOVpKbImAQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  vendorHash = "sha256-Cm/YWyByIaLgF/AVVo94kCQFncZlHafNP5aRA58rcDM=";
+  vendorHash = "sha256-6YJ0K5KQ+k6WOs5eBBSFRiHdwtp1Z7aJmfA79vmWdxI=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
-    "-X github.com/pocket-id/pocket-id/backend/internal/common.Version=${finalAttrs.version}"
+    "-X github.com/pocket-id/pocket-id/backend/internal/version.Current=${finalAttrs.version}"
     "-buildid=${finalAttrs.version}"
   ];
 
@@ -64,13 +64,13 @@ buildGoModule (finalAttrs: {
       nodejs
       pnpmConfigHook
       pnpmBuildHook
-      pnpm_11
+      pnpm_12
     ];
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
-      pnpm = pnpm_11;
+      pnpm = pnpm_12;
       fetcherVersion = 5;
-      hash = "sha256-ioO8DfAs5UgqsRdwIHYhqQv67PLOslk03k+LXd1yKXA=";
+      hash = "sha256-T5qyPwyJAksGtwfD2s+WflDPcTHbKmERT02MG3MUuOU=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";
