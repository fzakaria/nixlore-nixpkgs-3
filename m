From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ati_unfree fails to compile with newer kernel versions
Date: Thu, 12 Jun 2014 06:25:03 +0000
Message-ID: <2912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2912
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was given a tip by vcunat to upgrade the kernel to see if my GPU requires a newer kernel version (AMD has done a lot of adding to the linux kernel lately). But I received the same error when I tried upgrading to linuxPackages_3_14 and linuxPackages_latest:

/tmp/nix-build-ati-drivers-13.12-3.14.6.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_acpi.c: In function 'KCL_ACPI_GetHandles':
/tmp/nix-build-ati-drivers-13.12-3.14.6.drv-0/common/lib/modules/fglrx/build_mod/2.6.x/kcl_acpi.c:796:59: error: 'struct acpi_dev_node' has no member named 'handle'
         pInfo->video_handle = pInfo->pcidev->dev.acpi_node.handle;

Can someone reproduce this? Suggested fix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2912
