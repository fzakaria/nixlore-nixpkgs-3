From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/installer: Include bcachefs in latest kernel boot option."
Date: Mon, 21 Dec 2026 22:43:00 +0000
Message-ID: <605747.patch.e38c182b8397@nixpkgs.nixlore.dev>
In-Reply-To: <605747@nixpkgs.nixlore.dev>
References: <605747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605747/commits/e38c182b8397059167fffb8032402c0b815a4195
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1b68466acfb1f616a2b09c59f1afb276c8f176d0.
---
 nixos/modules/installer/cd-dvd/latest-kernel.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/latest-kernel.nix b/nixos/modules/installer/cd-dvd/latest-kernel.nix
index 20190ebd2531..53b9af38ba0b 100644
--- a/nixos/modules/installer/cd-dvd/latest-kernel.nix
+++ b/nixos/modules/installer/cd-dvd/latest-kernel.nix
@@ -2,7 +2,6 @@
 {
   boot.kernelPackages = pkgs.linuxPackages_latest;
   boot.supportedFilesystems.zfs = false;
-  boot.supportedFilesystems.bcachefs = true;
   environment.etc."nixos-generate-config.conf".text = ''
     [Defaults]
     Kernel=latest
