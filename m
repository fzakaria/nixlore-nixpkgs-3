From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apko: 1.5.13 -> 1.5.17
Date: Tue, 15 Dec 2026 20:46:02 +0000
Message-ID: <602948.patch.425aaa919685@nixpkgs.nixlore.dev>
In-Reply-To: <602948@nixpkgs.nixlore.dev>
References: <602948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602948/commits/425aaa91968534bb83db112ea9e9da8c741f2c5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apko/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index 19aceca0fe90..94c601d73d9a 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "apko";
-  version = "1.5.13";
+  version = "1.5.17";
 
   src = fetchFromGitHub {
     owner = "chainguard-dev";
     repo = "apko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Yu+gjuVAJ+NoUKBrJ3nJDpS//VL9PEqd35YdCn8rqo=";
+    hash = "sha256-2Yxkp/gZpMh1hdyDE/SINpyCnQYbn458wUSm34WuxSs=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  vendorHash = "sha256-tl/tRpqeYU3oMFJOnaubLqYLAbv44ioYPDnhJ52TFlQ=";
+  vendorHash = "sha256-AZgScQ+Fi2WtdMVOy89ZMGg3fiOwpJIM8zlLRuEMPE8=";
 
   excludedPackages = [
     "internal/gen-jsonschema"
