From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/47] codegrab: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:29 +0000
Message-ID: <606552.patch.d8c1af6b7e21@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/d8c1af6b7e210488fae72ed9982ab6acaefa7885
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codegrab/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codegrab/package.nix b/pkgs/by-name/co/codegrab/package.nix
index 2dc47310289f..c4f95ee5c7fb 100644
--- a/pkgs/by-name/co/codegrab/package.nix
+++ b/pkgs/by-name/co/codegrab/package.nix
@@ -35,9 +35,11 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git and source
   preBuild = ''
-    ldflags+=" -X=github.com/epilande/codegrab/internal/utils.CommitSHA=$(cat COMMIT)"
+    ldflags+=("-X=github.com/epilande/codegrab/internal/utils.CommitSHA=$(cat COMMIT)")
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Interactive CLI tool for selecting and bundling code into a single, LLM-ready output file";
     homepage = "https://github.com/epilande/codegrab";
