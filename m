From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/67] rocmPackages_10.rocminfo: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:53 +0000
Message-ID: <598757.patch.4612ade63299@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/4612ade632994d5fb26163ee0694d26df622a992
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130453.TzjjKJBlJM4vIGtdyfIewHGTxIM8v6om_GKBwimM7kc@z>

---
 pkgs/development/rocm-modules/10/default.nix          | 2 +-
 pkgs/development/rocm-modules/10/rocminfo/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index fb45a28b95ea..6a7c212f9fea 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -51,7 +51,7 @@ let
 
       rocm-core = self.callPackage ./rocm-core { stdenv = origStdenv; };
 
-      #  rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
+      rocminfo = self.callPackage ./rocminfo { stdenv = origStdenv; };
 
       rocprofiler-register = self.callPackage ./rocprofiler-register {
         inherit (llvm) clang;
diff --git a/pkgs/development/rocm-modules/10/rocminfo/default.nix b/pkgs/development/rocm-modules/10/rocminfo/default.nix
index 1cfbe4ddc9b7..639e98ef411a 100644
--- a/pkgs/development/rocm-modules/10/rocminfo/default.nix
+++ b/pkgs/development/rocm-modules/10/rocminfo/default.nix
@@ -12,18 +12,18 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "7.2.4";
+  version = "10.0";
   pname = "rocminfo";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocminfo"
       "shared"
     ];
-    hash = "sha256-0esRBEXVibC2uzyonpc0ABNNHQ2NAWZrBmmg6p1zP0c=";
+    hash = "sha256-GC2KKk8WBwAetGyxoy16bQXi2o+NeETyH7rK+RleNGg=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocminfo";
 
