From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Wed, 11 Jan 2017 21:11:17 +0000
Message-ID: <20471.c271995610@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-271995610
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar to be clear about the `nixos-install` vs. `chroot` point I made, the vast majority of what `nixos-install` does is copying files into the guest store, and that's also a big part of what's pretty slow inside the VM. If we factored the functionality a little differently and set up the store outside the VM, then only installed grub inside it, I think that'd vastly improve the speed situation.

The way I see it, needing to run inside a VM is a smell, FWIW. It means that a particular piece of software assumes something global. In the grub installer, it assumes that a mounted filesystem corresponds to a device it needs to write a bootloader to. It might be a pain to change the grub installer, but in general we shouldn't need to depend on a full isolated kernel.
