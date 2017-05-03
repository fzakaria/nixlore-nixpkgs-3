From: "Yaakov M Nemoy" <loupgaroublond@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix redundant parameterization of terraform
Date: Wed, 03 May 2017 05:29:15 +0000
Message-ID: <25472.patch.8fd28cb47048@nixpkgs.nixlore.dev>
In-Reply-To: <25472@nixpkgs.nixlore.dev>
References: <25472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25472/commits/8fd28cb47048e156eaf59503105de85b022ff7d2
X-GitHub-Login: loupgaroublond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2ffe7bbf6b1..445a3e89e763 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18386,9 +18386,7 @@ with pkgs;
   terraform_0_9 = terraform_0_9_4;
   terraform = terraform_0_9;
 
-  terragrunt = callPackage ../applications/networking/cluster/terragrunt {
-    terraform = terraform;
-  };
+  terragrunt = callPackage ../applications/networking/cluster/terragrunt {};
 
   terragrunt_0_11_1 = callPackage ../applications/networking/cluster/terragrunt/0.11.1.nix {
     terraform = terraform_0_8;
