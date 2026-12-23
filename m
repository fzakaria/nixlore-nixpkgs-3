From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/47] manifest-tool: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:42 +0000
Message-ID: <606552.patch.7bc61e215208@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/7bc61e215208931271bd0a44fd97fa3bb5c5b4b0
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifest-tool/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manifest-tool/package.nix b/pkgs/by-name/ma/manifest-tool/package.nix
index 72a6fa441ffc..87952dab3106 100644
--- a/pkgs/by-name/ma/manifest-tool/package.nix
+++ b/pkgs/by-name/ma/manifest-tool/package.nix
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
   ];
 
   preConfigure = ''
-    export ldflags+=" -X main.gitCommit=$(cat .git-revision)"
+    export ldflags+=("-X main.gitCommit=$(cat .git-revision)")
   '';
 
   tags = lib.optionals stdenv.hostPlatform.isStatic [
@@ -55,6 +55,8 @@ buildGoModule (finalAttrs: {
     package = manifest-tool;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command line tool to create and query container image manifest list/indexes";
     mainProgram = "manifest-tool";
