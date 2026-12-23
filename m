From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/47] codecrafters-cli: enable structuredAttrs
Date: Wed, 23 Dec 2026 17:30:28 +0000
Message-ID: <606552.patch.cd72c3bf78dc@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/cd72c3bf78dc53635c9ecc04e7aff66b0556d859
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecrafters-cli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
index c9d57cf22eee..679281a60052 100644
--- a/pkgs/by-name/co/codecrafters-cli/package.nix
+++ b/pkgs/by-name/co/codecrafters-cli/package.nix
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
 
   # ldflags based on metadata from git
   preBuild = ''
-    ldflags+=" -X github.com/codecrafters-io/cli/internal/utils.Commit=$(cat COMMIT)"
+    ldflags+=("-X github.com/codecrafters-io/cli/internal/utils.Commit=$(cat COMMIT)")
   '';
 
   # We need to disable tests because the tests for respecting .gitignore
@@ -44,6 +44,8 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ git ];
 
+  __structuredAttrs = true;
+
   meta = {
     description = "CodeCrafters CLI to run tests";
     mainProgram = "codecrafters";
