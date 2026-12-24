From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.30.0 -> 3.33.1
Date: Thu, 24 Dec 2026 16:06:40 +0000
Message-ID: <606965.patch.2708dbfecd23@nixpkgs.nixlore.dev>
In-Reply-To: <606965@nixpkgs.nixlore.dev>
References: <606965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606965/commits/2708dbfecd231da13ce143789845df44864a4755
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vale-cli/vale/compare/v3.30.0...v3.33.1

Changelog: https://github.com/vale-cli/vale/releases/tag/v3.33.1
---
 pkgs/by-name/va/vale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index 8de2500804f1..f01e751d095d 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vale";
-  version = "3.30.0";
+  version = "3.33.1";
 
   subPackages = [ "cmd/vale" ];
 
@@ -18,13 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "vale-cli";
     repo = "vale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8thzD6i0ZN78ZxKOVildLmHIpGhG+Mt+a68BLYEvK9o=";
+    hash = "sha256-9gxtR9158d4qUP8LECJoWgvKKq0oCh34/eXLajmOUi0=";
   };
 
   # go mod vendor prunes go-tree-sitter/php/tree_sitter/ because it is
   # headers-only. see https://github.com/golang/go/issues/26366
   proxyVendor = true;
-  vendorHash = "sha256-POGX/mjQX6V978w8ZY6l2GfEoJHGXwa/e0kCPtDQKXk=";
+  vendorHash = "sha256-bQPYbVwwP3YqPpqIRZemUu/0eIrRkoxLyFXMYf5kAHk=";
 
   ldflags = [
     "-s"
