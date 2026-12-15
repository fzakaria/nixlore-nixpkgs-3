From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.30.0 -> 3.31.0
Date: Tue, 15 Dec 2026 18:48:52 +0000
Message-ID: <602902.patch.790e06d4f693@nixpkgs.nixlore.dev>
In-Reply-To: <602902@nixpkgs.nixlore.dev>
References: <602902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602902/commits/790e06d4f6930b11344ae44cfd1d3939d180f695
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index 8de2500804f1..a9f6d3ce6f06 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vale";
-  version = "3.30.0";
+  version = "3.31.0";
 
   subPackages = [ "cmd/vale" ];
 
@@ -18,13 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8thzD6i0ZN78ZxKOVildLmHIpGhG+Mt+a68BLYEvK9o=";
+    hash = "sha256-3gUU4kRBNRL4L030zgL1VVNHmXs1gyG7Bz0fdlh3CPw=";
   };
 
   # go mod vendor prunes go-tree-sitter/php/tree_sitter/ because it is
   # headers-only. see https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-POGX/mjQX6V978w8ZY6l2GfEoJHGXwa/e0kCPtDQKXk=";
+  vendorHash = "sha256-hfZLE6vbWYddVtFrcZ788LmlwHyCrFuPloywKCY+yrI=";
 
   ldflags = [
     "-s"
