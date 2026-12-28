From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alive2: 21.0 -> 22.0
Date: Mon, 28 Dec 2026 01:43:15 +0000
Message-ID: <608292.patch.62037527346b@nixpkgs.nixlore.dev>
In-Reply-To: <608292@nixpkgs.nixlore.dev>
References: <608292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608292/commits/62037527346b120bf9553600485b0ae1dbbb53f9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/al/alive2/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
index d9bf92fabe9f..fa2f39cde72a 100644
--- a/pkgs/by-name/al/alive2/package.nix
+++ b/pkgs/by-name/al/alive2/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  llvmPackages_21,
+  llvmPackages_22,
   fetchFromGitHub,
   re2c,
   z3,
@@ -12,13 +12,12 @@
   nix-update-script,
 }:
 let
-  # pin to llvm_21 as alive2 v21 fails tests on llvm >= 22
-  # unpin when updating to a release matching default llvmPackages
-  llvmPackages = llvmPackages_21;
+  # pin to llvm_22 as alive2 v22 targets LLVM 22
+  llvmPackages = llvmPackages_22;
 in
 llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "alive2";
-  version = "21.0";
+  version = "22.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -27,7 +26,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     owner = "AliveToolkit";
     repo = "alive2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LL6/Epn6iHQJGKb8PX+U6zvXK/WTlvOIJPr6JuGRsSU=";
+    hash = "sha256-VCI3eO+JrFokSj+Jxohl4CkTyDkzcF5jV2fNaoSsmhg=";
   };
 
   nativeBuildInputs = [
