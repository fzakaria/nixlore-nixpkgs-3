From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] Revert "linux: Adds patch for fixing wifi on raspberry pi"
Date: Thu, 14 Mar 2019 21:24:22 +0000
Message-ID: <57667.patch.b01a89d58f11@nixpkgs.nixlore.dev>
In-Reply-To: <57667@nixpkgs.nixlore.dev>
References: <57667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57667/commits/b01a89d58f117c485f16c97a388da6227d8f0103
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream 4.19.20 contains this patch already.

This reverts commit 43f4fb3c52fd8ecab119b0aa0ecab6eac0888a8f.
---
 pkgs/os-specific/linux/kernel/patches.nix        |  4 ----
 .../linux/kernel/raspberry-pi-wifi-fix.patch     | 16 ----------------
 pkgs/top-level/all-packages.nix                  |  1 -
 3 files changed, 21 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/raspberry-pi-wifi-fix.patch

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 38b642600b84..d54e0153229d 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -58,8 +58,4 @@ rec {
     };
   };
 
-  raspberry_pi_wifi_fix = rec {
-    name = "raspberry-pi-wifi-fix";
-    patch = ./raspberry-pi-wifi-fix.patch;
-  };
 }
diff --git a/pkgs/os-specific/linux/kernel/raspberry-pi-wifi-fix.patch b/pkgs/os-specific/linux/kernel/raspberry-pi-wifi-fix.patch
deleted file mode 100644
index 355715f26b95..000000000000
--- a/pkgs/os-specific/linux/kernel/raspberry-pi-wifi-fix.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/drivers/mmc/host/sdhci-iproc.c b/drivers/mmc/host/sdhci-iproc.c
-index d0e83db42ae5..94eeed2a1b53 100644
---- a/drivers/mmc/host/sdhci-iproc.c
-+++ b/drivers/mmc/host/sdhci-iproc.c
-@@ -279,7 +279,10 @@ static int sdhci_iproc_probe(struct platform_device *pdev)
- 
- 	iproc_host->data = iproc_data;
- 
--	mmc_of_parse(host->mmc);
-+	ret = mmc_of_parse(host->mmc);
-+	if (ret)
-+		goto err;
-+
- 	sdhci_get_of_property(pdev);
- 
- 	host->mmc->caps |= iproc_host->data->mmc_caps;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 030fda3a1aea..6b0a0a6e500d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14125,7 +14125,6 @@ with pkgs;
         # when adding a new linux version
         # kernelPatches.cpu-cgroup-v2."4.11"
         kernelPatches.modinst_arg_list_too_long
-        kernelPatches.raspberry_pi_wifi_fix
       ];
   };
 
