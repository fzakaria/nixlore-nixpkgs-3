From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alist: 3.69.0 -> 3.70.0
Date: Mon, 28 Dec 2026 05:46:43 +0000
Message-ID: <608356.patch.776262580d8a@nixpkgs.nixlore.dev>
In-Reply-To: <608356@nixpkgs.nixlore.dev>
References: <608356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608356/commits/776262580d8aeb6e2013ec2e00a7e7026cbacf97
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 982096e69821f100cbe486c24c11a47f2364cdfc)
---
 pkgs/by-name/al/alist/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alist/package.nix b/pkgs/by-name/al/alist/package.nix
index 30e73a55e7b9..9374306632ab 100644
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
 
