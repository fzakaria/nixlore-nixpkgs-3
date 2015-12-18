From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] Fix kernel config names for BRCMFMAC_*
Date: Fri, 18 Dec 2015 08:20:47 +0000
Message-ID: <11804.patch.59654c07bc36@nixpkgs.nixlore.dev>
In-Reply-To: <11804@nixpkgs.nixlore.dev>
References: <11804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11804/commits/59654c07bc36cd6cf430956f5289045f5ef3450c
X-GitHub-Login: AveryLychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc719c24375d9d6350f2c676e5b2fb5d0a34f85f)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index dfcbdd58f6f0..df42004f1b8e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -483,8 +483,8 @@ with stdenv.lib;
   ''}
 
   # Enable PCIe and USB for the brcmfmac driver
-  CONFIG_BRCMFAC_USB? y
-  CONFIG_BRCMFAC_PCIE? y
+  BRCMFMAC_USB? y
+  BRCMFMAC_PCIE? y
 
   ${kernelPlatform.kernelExtraConfig or ""}
   ${extraConfig}
