From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Linux: Enable PCIe and USB support for brcmfmac
Date: Sat, 03 Oct 2015 19:30:58 +0000
Message-ID: <10212.patch.d5e0d22d0f51@nixpkgs.nixlore.dev>
In-Reply-To: <10212@nixpkgs.nixlore.dev>
References: <10212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10212/commits/d5e0d22d0f518133af5fbb3656021a3b5b2401ec
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e7f0b0297dee0c00c4872da7c56d4661023cb55a)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 7b8a18613650..dfcbdd58f6f0 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -482,6 +482,10 @@ with stdenv.lib;
     FW_LOADER_USER_HELPER_FALLBACK y
   ''}
 
+  # Enable PCIe and USB for the brcmfmac driver
+  CONFIG_BRCMFAC_USB? y
+  CONFIG_BRCMFAC_PCIE? y
+
   ${kernelPlatform.kernelExtraConfig or ""}
   ${extraConfig}
 ''
