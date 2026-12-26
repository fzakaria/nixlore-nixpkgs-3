From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alist: 3.69.0 -> 3.70.0
Date: Sat, 26 Dec 2026 15:22:29 +0000
Message-ID: <607672.patch.982096e69821@nixpkgs.nixlore.dev>
In-Reply-To: <607672@nixpkgs.nixlore.dev>
References: <607672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607672/commits/982096e69821f100cbe486c24c11a47f2364cdfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alist/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index ae33f5a143b0..c55b955531ea 100644
--- a/pkgs/by-name/al/alist/package.nix
+++ b/pkgs/by-name/al/alist/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alist";
-  version = "3.69.0";
+  version = "3.70.0";
 
   src = fetchFromGitHub {
     owner = "AlistGo";
     repo = "alist";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CC5HNsbjdBtLYsj8Evg6zhYuI806+fXBmdFeHJASyNE=";
+    hash = "sha256-QCsfnWqWa90irjI5XE59pDxde4AcsryuT1dFclyzYF0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -95,10 +95,10 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     updateScript = lib.getExe (callPackage ./update.nix { });
-    webVersion = "3.67.0";
+    webVersion = "3.70.0";
     web = fetchzip {
       url = "https://github.com/AlistGo/alist-web/releases/download/${finalAttrs.passthru.webVersion}/dist.tar.gz";
-      hash = "sha256-vkVFo85B9RdyDqfcIEWnlqnRpU9Q0/8yx+rzFMExPoM=";
+      hash = "sha256-wQusammXltUJ/jYrCO/pTFq/gdJe5YSnUcfvNXEY6IU=";
     };
   };
 
