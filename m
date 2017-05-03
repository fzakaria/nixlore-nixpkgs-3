From: "Yaakov M Nemoy" <loupgaroublond@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update terragrunt to latest release 0.12.5
Date: Wed, 03 May 2017 05:29:13 +0000
Message-ID: <25472.patch.9fd27e9c3ae7@nixpkgs.nixlore.dev>
In-Reply-To: <25472@nixpkgs.nixlore.dev>
References: <25472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25472/commits/9fd27e9c3ae74f3d5754fcb7c9e74e362dcf9662
X-GitHub-Login: loupgaroublond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the terragrunt version, sets its sha256 sum and sets a dependency
on the latest Terraform 0.9.4
---
 pkgs/applications/networking/cluster/terragrunt/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                             | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terragrunt/default.nix b/pkgs/applications/networking/cluster/terragrunt/default.nix
index 7ed2cef0e3ba..b245b78e10ab 100644
--- a/pkgs/applications/networking/cluster/terragrunt/default.nix
+++ b/pkgs/applications/networking/cluster/terragrunt/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "terragrunt-${version}";
-  version = "0.11.1";
+  version = "0.12.15";
 
   goPackagePath = "github.com/gruntwork-io/terragrunt";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     rev    = "v${version}";
     owner  = "gruntwork-io";
     repo   = "terragrunt";
-    sha256 = "061ix4m64i8bvjpqm6hn83nnkvqrp5y0hh5gzmxiik2nz3by1rx5";
+    sha256 = "1khmxqzhhkr6km4zfn0q3zm55wgc92hrayvqkf9snzr816c1qzp3";
   };
 
   goDeps = ./deps.nix;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61e36c33aad6..5db012659c0e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18387,7 +18387,7 @@ with pkgs;
   terraform = terraform_0_9;
 
   terragrunt = callPackage ../applications/networking/cluster/terragrunt {
-    terraform = terraform_0_8;
+    terraform = terraform;
   };
 
   terragrunt_0_9_8 = callPackage ../applications/networking/cluster/terragrunt/0.9.8.nix {
