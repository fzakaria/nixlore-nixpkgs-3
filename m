From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zx: unpin nodejs version
Date: Wed, 16 Dec 2026 16:25:40 +0000
Message-ID: <603258.patch.df5b8d4af3f7@nixpkgs.nixlore.dev>
In-Reply-To: <603258@nixpkgs.nixlore.dev>
References: <603258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603258/commits/df5b8d4af3f71bc5cb62939b2bb0071c4770dcc6
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream lists their node version as any greater than 12, so unpinning
should be fine
---
 pkgs/by-name/zx/zx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zx/package.nix b/pkgs/by-name/zx/zx/package.nix
index 32a8094310d6..03c289bd5fa4 100644
--- a/pkgs/by-name/zx/zx/package.nix
+++ b/pkgs/by-name/zx/zx/package.nix
@@ -4,7 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   esbuild,
-  nodejs_22,
+  nodejs,
   versionCheckHook,
   nix-update-script,
 }:
@@ -46,7 +46,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-yr4oPr4tTFfl+uUc2RJnVkmzSVHrw2adzWuZ+R2bQaU=";
 
-  nodejs = nodejs_22;
+  nodejs = nodejs;
 
   makeCacheWritable = true;
 
