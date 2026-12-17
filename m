From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cosign: 3.1.3 -> 3.1.6
Date: Thu, 17 Dec 2026 09:39:11 +0000
Message-ID: <603608.patch.039b067f2d26@nixpkgs.nixlore.dev>
In-Reply-To: <603608@nixpkgs.nixlore.dev>
References: <603608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603608/commits/039b067f2d2604fca5061b066d8a35ca984dd26c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217093911.54r3JyRhZ0NOg-JoYlMg9djp5TgEXzqBq1sno7w52H4@z>

(cherry picked from commit a5386435ebccc021edee59bdc02426253a6a6aa9)
---
 pkgs/by-name/co/cosign/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosign/package.nix b/pkgs/by-name/co/cosign/package.nix
index 7a84d52232bd..5ca15505b4b9 100644
--- a/pkgs/by-name/co/cosign/package.nix
+++ b/pkgs/by-name/co/cosign/package.nix
@@ -13,13 +13,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cosign";
-  version = "3.1.3";
+  version = "3.1.6";
 
   src = fetchFromGitHub {
     owner = "sigstore";
     repo = "cosign";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6YgCEeDwjNNMMh1tE/DUbScR7ZYf+FNMhFs+q7b0MuM=";
+    hash = "sha256-QKCiwLDpjpvdVMJYnOLMUETl+7+1BWFEwpyeY9Xh95o=";
   };
 
   buildInputs = lib.optional (stdenv.hostPlatform.isLinux && pivKeySupport) (lib.getDev pcsclite);
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     installShellFiles
   ];
 
-  vendorHash = "sha256-1ouPW3HBjyTB2qRg7DNNLs5eO8UF1UKJLYPPNfJX4NU=";
+  vendorHash = "sha256-Rn3Q0uvHaIfVleio7RyQUvcAf8x/RPIQpNgPgh2kf90=";
 
   subPackages = [
     "cmd/cosign"
