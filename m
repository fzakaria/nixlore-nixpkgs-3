From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: enable support for brcmfmac driver
Date: Sun, 20 Sep 2015 22:06:39 +0000
Message-ID: <9969.patch.149a08e3a825@nixpkgs.nixlore.dev>
In-Reply-To: <9969@nixpkgs.nixlore.dev>
References: <9969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9969/commits/149a08e3a8259ea883ca255679d7f4e5d2ca8dd6
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables a couple options necessary for the brcmfmac wireless
driver.

With this commit, wireless will work on mid-2015 MacBook Pros with the
default kernel configuration in NixOS.

For more details about this driver, see:
https://wireless.wiki.kernel.org/en/users/Drivers/brcm80211#brcmfmac

Fixes #9948
---
 pkgs/os-specific/linux/kernel/common-config.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 386004dad43a..a38f1c02c357 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -119,6 +119,11 @@ with stdenv.lib;
     B43_PHY_HT? y
   ''}
   BCMA_HOST_PCI? y
+  ${if versionAtLeast version "3.17" then ''
+    BRCMFMAC_SDIO y
+    BRCMFMAC_USB y
+    BRCMFMAC_PCIE y
+  ''}
 
   # Enable various FB devices.
   FB y
