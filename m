From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't upgrade kernel with broadcom-sta
Date: Tue, 17 Jun 2014 01:02:04 +0000
Message-ID: <2988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2988
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to upgrade to the kernel for some time, due to an error during the build of the modules regarding inconsistent kernel versions, between the stable kernel (linuxPackages_3_12) and the upgraded kernel (linuxPackages_3_14). This is probably due to the fact that broadcom-sta refered to the current kernel and not the kernel it was upgrading to. Visa vi it will only find the current environments kernel, while at the same time it's specified that broadcom-sta is supposed to build for the newer kernel.

Though this is all speculation and requires confirmation, but it is something that prevents kernel upgrade and should be addressed.

EDIT: I think I've encountered the problem. Either nix fetches the broadcom-sta package specificly made for the 3.12 kernel (least likely), the nix packaging is not declarative enough (a little more likely) or the build process stipulates an incorrect directory for building the kernel module (most likely).

This is most likely the culprit:
pkgs/os-specific/linux/broadcom-sta/default.nix

In any case, I haven't tried other kernels this time around. But I did try to install 3.13 and 3.14, with the same errors: inconsistent kernel versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2988
