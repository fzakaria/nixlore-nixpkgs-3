From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosign: 3.1.6 -> 3.1.7
Date: Thu, 17 Dec 2026 23:04:38 +0000
Message-ID: <603988.patch.132a6980afc2@nixpkgs.nixlore.dev>
In-Reply-To: <603988@nixpkgs.nixlore.dev>
References: <603988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603988/commits/132a6980afc2f8b2d8077977503111c3afe26627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosign/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosign/package.nix b/pkgs/by-name/co/cosign/package.nix
index 5ca15505b4b9..49b74d67c263 100644
--- a/pkgs/by-name/co/cosign/package.nix
+++ b/pkgs/by-name/co/cosign/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cosign";
-  version = "3.1.6";
+  version = "3.1.7";
 
   src = fetchFromGitHub {
     owner = "sigstore";
     repo = "cosign";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QKCiwLDpjpvdVMJYnOLMUETl+7+1BWFEwpyeY9Xh95o=";
+    hash = "sha256-gPLw5hK7pTiUG4ABwvHwR37IcOqkANyhvsYdclxVMzU=";
   };
 
   buildInputs = lib.optional (stdenv.hostPlatform.isLinux && pivKeySupport) (lib.getDev pcsclite);
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     installShellFiles
   ];
 
-  vendorHash = "sha256-Rn3Q0uvHaIfVleio7RyQUvcAf8x/RPIQpNgPgh2kf90=";
+  vendorHash = "sha256-ZxQRUdMcmX9Km2MBGOinZ7MuQSmJVBdcYBv8jYhUYs4=";
 
   subPackages = [
     "cmd/cosign"
