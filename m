From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apx: enable structuredAttrs
Date: Thu, 24 Dec 2026 11:49:39 +0000
Message-ID: <606869.patch.b33cba2e717f@nixpkgs.nixlore.dev>
In-Reply-To: <606869@nixpkgs.nixlore.dev>
References: <606869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606869/commits/b33cba2e717f68412835f5c6281f87bf35330b54
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index 2ba7e78d6ce7..8d6a3751a6b9 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -117,6 +117,8 @@ buildGoModule (finalAttrs: {
     nix-update apx
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Vanilla OS package manager";
     longDescription = ''
