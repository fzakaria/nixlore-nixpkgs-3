From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Don't make a beagleboard platform variant, just update the existing one.
Date: Wed, 01 Nov 2017 21:59:40 +0000
Message-ID: <31110.patch.a1db83c5052a@nixpkgs.nixlore.dev>
In-Reply-To: <31110@nixpkgs.nixlore.dev>
References: <31110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31110/commits/a1db83c5052a3d6d9234e3f3b031881e5334774a
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 8eca96dd8a74..36b62edf4d43 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -473,18 +473,13 @@ rec {
 
   beaglebone = armv7l-hf-multiplatform // {
     name = "beaglebone";
-    kernelBaseConfig = "omap2plus_defconfig";
+    kernelBaseConfig = "bb.org_defconfig";
     kernelAutoModules = false;
     kernelExtraConfig = ""; # TBD kernel config
     kernelTarget = "zImage";
     uboot = null;
   };
 
-  bb-org-beaglebone = beaglebone // {
-    name = "bb-org-beaglebone";
-    kernelBaseConfig = "bb.org_defconfig";
-  };
-
   armv7l-hf-multiplatform = {
     name = "armv7l-hf-multiplatform";
     kernelMajor = "2.6"; # Using "2.6" enables 2.6 kernel syscalls in glibc.
