From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zx: unpin nodejs version
Date: Mon, 28 Dec 2026 22:10:34 +0000
Message-ID: <608689.patch.4d559800290d@nixpkgs.nixlore.dev>
In-Reply-To: <608689@nixpkgs.nixlore.dev>
References: <608689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608689/commits/4d559800290da312befbced99704fb1e8819fab2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream lists their node version as any greater than 12, so unpinning
should be fine

(cherry picked from commit df5b8d4af3f71bc5cb62939b2bb0071c4770dcc6)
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
 
