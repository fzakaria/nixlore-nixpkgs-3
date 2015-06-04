From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kernel-config: Enable framebuffer console for BIOS systems & /proc/config.gz for ARM
Date: Thu, 04 Jun 2015 12:38:30 +0000
Message-ID: <8173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8173
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit is needed to fix #8139 as some EFI fixes to GRUB (commit 159fed47bcfab67d36d4959fb3ac952a7ad9128c) now apparently cause the kernel  to boot in graphical/framebuffer mode instead of text mode. The second one fixes `/proc/config.gz` not existing on ARM even though it should.

I tested the FB_VESA thing on i686 Virtualbox only, no other x86 NixOS systems around.

cc @wkennington for #8139, and kernel maintainers @thoughtpolice @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8173
base-commit: 18b5bd8dcac19e040b34dd6393ac3bdf757c3566
