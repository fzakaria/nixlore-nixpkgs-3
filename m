From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/47] alist: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:22 +0000
Message-ID: <606552.patch.01171eb60f87@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/01171eb60f87db0e1ee39fb40bc081146796ab6f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alist/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index 30e73a55e7b9..ae33f5a143b0 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -58,9 +58,9 @@ buildGoModule (finalAttrs: {
   '';
 
   preBuild = ''
-    ldflags+=" -X \"github.com/alist-org/alist/v3/internal/conf.GoVersion=$(go version | sed 's/go version //')\""
-    ldflags+=" -X \"github.com/alist-org/alist/v3/internal/conf.BuiltAt=$(cat SOURCE_DATE_EPOCH)\""
-    ldflags+=" -X github.com/alist-org/alist/v3/internal/conf.GitCommit=$(cat COMMIT)"
+    ldflags+=("-X \"github.com/alist-org/alist/v3/internal/conf.GoVersion=$(go version | sed 's/go version //')\"")
+    ldflags+=("-X \"github.com/alist-org/alist/v3/internal/conf.BuiltAt=$(cat SOURCE_DATE_EPOCH)\"")
+    ldflags+=("-X github.com/alist-org/alist/v3/internal/conf.GitCommit=$(cat COMMIT)")
   '';
   __darwinAllowLocalNetworking = true;
 
@@ -102,6 +102,8 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "File list/WebDAV program that supports multiple storages";
     longDescription = ''
