From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnd: 0.20.8-beta -> 0.22.0-beta
Date: Tue, 29 Dec 2026 19:12:09 +0000
Message-ID: <609069.patch.5a7cb736bee8@nixpkgs.nixlore.dev>
In-Reply-To: <609069@nixpkgs.nixlore.dev>
References: <609069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609069/commits/5a7cb736bee89df489dbb65c98e8b98ab0afb2bb
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/604385.

Release: https://github.com/lightningnetwork/lnd/releases/tag/v0.22.0-beta

Not-cherry-picked-because: LND requires Go 1.27.5. Use buildGo127Module because the default builder on release-26.05 uses Go 1.26. Also because a previous version was 0.20.8-beta, while on master it was 0.21.8-beta. Now 0.20.x is EOL and everyone should use 0.22.x, not 0.20.x and not 0.21.x.
---
 pkgs/by-name/ln/lnd/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index d04f42259fc2..90f15db9da76 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   lib,
   tags ? [
@@ -21,18 +21,19 @@
   ],
 }:
 
-buildGoModule (finalAttrs: {
+# LND requires Go 1.27.5; the default builder on release-26.05 uses Go 1.26.
+buildGo127Module (finalAttrs: {
   pname = "lnd";
-  version = "0.20.8-beta";
+  version = "0.22.0-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-UUnJ4Z6Pb0PrO0ZFNcRhJllZiS1jpIXgB5Hsxge5drs=";
+    hash = "sha256-I3NXlnjxgozpyczg9eQq8YtwujL0eNlQ9KPBdKs3DxI=";
   };
 
-  vendorHash = "sha256-yCAOi4ne9ws/v8DVwgyL+hYEozE4vc8VvYtBU6rY5W8=";
+  vendorHash = "sha256-Mo4zI5q0yzo0GxTxUCDUqivDZ0YWTB0Y7IpjuoQ+Urc=";
 
   subPackages = [
     "cmd/lncli"
