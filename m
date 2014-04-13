From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix some USB keyboards not working in initrd shell
Date: Sun, 13 Apr 2014 06:25:03 +0000
Message-ID: <2169.c40300636@nixpkgs.nixlore.dev>
In-Reply-To: <2169@nixpkgs.nixlore.dev>
References: <2169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2169#issuecomment-40300636
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably related; let me know if I should open a new bug:

I had to add `"ohci_pci"` to `boot.initrd.kernelModules` when the kernel changed from 3.10 to 3.12.  Without the addition, I wasn't able to enter my LUKS encryption passphrase on boot.  Probably https://bugs.launchpad.net/ubuntu/+source/initramfs-tools/+bug/1238194

This commit didn't fix the problem for me (I tried it using `NIX_PATH=... nixos-rebuild build` and then `./result/sw/bin/nixos-generate-config`).
