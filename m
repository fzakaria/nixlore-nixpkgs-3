From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.30.0 -> 3.33.2
Date: Sun, 27 Dec 2026 17:41:32 +0000
Message-ID: <608144.patch.be3efd364655@nixpkgs.nixlore.dev>
In-Reply-To: <608144@nixpkgs.nixlore.dev>
References: <608144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608144/commits/be3efd3646558c13d65902c3f1bdf62c2098031e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index 8de2500804f1..c2f5c197cc31 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vale";
-  version = "3.30.0";
+  version = "3.33.2";
 
   subPackages = [ "cmd/vale" ];
 
@@ -18,13 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8thzD6i0ZN78ZxKOVildLmHIpGhG+Mt+a68BLYEvK9o=";
+    hash = "sha256-tVwx/le3YFp8dXDM7g8wwFiu0KWXgcZUiX21sICmDwo=";
   };
 
   # go mod vendor prunes go-tree-sitter/php/tree_sitter/ because it is
   # headers-only. see https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-POGX/mjQX6V978w8ZY6l2GfEoJHGXwa/e0kCPtDQKXk=";
+  vendorHash = "sha256-4ReECPlORvxcJIkC396ZCWl/AvOT4QZRQG+YZD3Ti1s=";
 
   ldflags = [
     "-s"
