From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2: Auto-detect other Linux and Windows installations?
Date: Mon, 20 Apr 2015 08:32:35 +0000
Message-ID: <7406.c94392628@nixpkgs.nixlore.dev>
In-Reply-To: <7406@nixpkgs.nixlore.dev>
References: <7406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7406#issuecomment-94392628
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that simply having a `/etc/lsb-release` placed on the NixOS partition is needed for `grub-mkconfig` of other distros to recognize the partition as another Linux installation.

**Edit:** So that turns out to be a bad idea, as then `grub-mkconfig` would need to be run in that other distro each time a `nixos-rebuild` is done in NixOS.

This isn't actually a NixOS-only problem: suppose I have a dual-boot system with Arch and Ubuntu, with Arch in charge of GRUB. If I were to update the kernel in the Ubuntu installation, the new kernel wouldn't appear in GRUB until `grub-mkconfig` is executed in the Arch system. This suggests to me that GRUB`s automatic detection of other installed Linux distributions is fundamentally broken...
