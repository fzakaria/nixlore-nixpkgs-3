From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: fix NVIDIA driver examples for X11
Date: Thu, 24 Dec 2026 18:32:48 +0000
Message-ID: <606993.patch.ac0c45be60d0@nixpkgs.nixlore.dev>
In-Reply-To: <606993@nixpkgs.nixlore.dev>
References: <606993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606993/commits/ac0c45be60d0a4961a95aee423f697cdae6d1ef6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explain how to allow unfree packages and set hardware.nvidia.open, which
is required since 560. Use hardware.nvidia.branch. Recommend 580 for
Maxwell, Pascal and Volta. Drop 340 since the last Xorg version that
supported it was 1.20. Document license requirement for 390 and 470 and
the Linux kernel version limit for 390.
---
 .../manual/configuration/x-windows.chapter.md | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
index ab0f50166333..efaf0d6e836d 100644
--- a/nixos/doc/manual/configuration/x-windows.chapter.md
+++ b/nixos/doc/manual/configuration/x-windows.chapter.md
@@ -204,24 +204,34 @@ Note that this will likely downgrade the performance compared to
 
 ## Proprietary NVIDIA drivers {#sec-x11-graphics-cards-nvidia}
 
-NVIDIA provides a proprietary driver for its graphics cards that has
-better 3D performance than the X.org drivers. It is not enabled by
-default because it's not free software. You can enable it as follows:
+To use the NVIDIA driver, first [allow unfree packages](#sec-customising-packages).
+For driver versions 560 and later, you must set [](#opt-hardware.nvidia.open).
+On Turing and newer GPUs, use the open source kernel modules:
 
 ```nix
-{ services.xserver.videoDrivers = [ "nvidia" ]; }
+{
+  services.xserver.videoDrivers = [ "nvidia" ];
+  hardware.nvidia.open = true;
+}
 ```
 
-If you have an older card, you may have to use one of the legacy drivers:
+For older GPUs, select a [legacy driver](https://nvidia.custhelp.com/app/answers/detail/a_id/3142)
+with [](#opt-hardware.nvidia.branch). For Maxwell, Pascal and Volta GPUs,
+use the 580 series with the proprietary kernel modules:
 
 ```nix
 {
-  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_470;
-  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_390;
-  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_340;
+  services.xserver.videoDrivers = [ "nvidia" ];
+  hardware.nvidia.branch = "legacy_580";
+  hardware.nvidia.open = false;
 }
 ```
 
+For Kepler GPUs, use `legacy_470` instead.
+For Fermi GPUs, use `legacy_390`, which requires a Linux kernel older than 7.2.
+Both branches require explicit acceptance of the [NVIDIA software license](https://www.nvidia.com/content/DriverDownloads/licence.php?lang=us).
+If you accept its terms, set `nixpkgs.config.nvidia.acceptLicense = true;`.
+
 You may need to reboot after enabling this driver to prevent a clash
 with other kernel modules.
 
