From: "Diego Pontoriero" <dpontor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 0.9.6 -> 0.9.9.
Date: Tue, 27 Jun 2017 22:06:13 +0000
Message-ID: <26915.patch.5b90fa01518f@nixpkgs.nixlore.dev>
In-Reply-To: <26915@nixpkgs.nixlore.dev>
References: <26915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26915/commits/5b90fa01518fc3c3d6e1ed014fe002f8bea2f573
X-GitHub-Login: diegs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 6 ++++++
 pkgs/top-level/all-packages.nix                            | 5 +++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index fa308c839568..d5f223afd5db 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -63,4 +63,10 @@ in {
     sha256 = "1f6z1zkklzpqgc7akgdz1g306ccmhni5lmg7i6g762n3qai60bnv";
     doCheck = true;
   };
+
+  terraform_0_9_9 = generic {
+    version = "0.9.9";
+    sha256 = "1pa9dd87dcjnn7fm1qn63da5qx87l7xjqlwiczrswcjfbismvl1p";
+    doCheck = true;
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff58787a2865..ca2f444c3e81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18644,10 +18644,11 @@ with pkgs;
     terraform_0_8_5
     terraform_0_8_8
     terraform_0_9_4
-    terraform_0_9_6;
+    terraform_0_9_6
+    terraform_0_9_9;
 
   terraform_0_8 = terraform_0_8_8;
-  terraform_0_9 = terraform_0_9_6;
+  terraform_0_9 = terraform_0_9_9;
   terraform = terraform_0_9;
 
   terraform-inventory = callPackage ../applications/networking/cluster/terraform-inventory {};
