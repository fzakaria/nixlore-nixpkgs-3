From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Sat, 31 Jan 2015 00:54:43 +0000
Message-ID: <4678.c72295873@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72295873
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kylescottmcgill Are you sure you're using the commit from this PR and the right ISO? I can't reproduce both problems. You seem to be building the graphical ISO, but are using the minimal variant.

It did remind me to try the graphical ISO as well. I tried it in Qemu. It booted and after `start display-manager` showed a cursor floating, so I guess the booting process is good.

Just to be sure:

```
cd $NIXPKGS
git fetch https://github.com/bobvanderlinden/nixpkgs.git feature-syslinuxiso:feature-syslinuxiso
git checkout feature-syslinuxiso
nix-build nixos/release.nix -A iso_minimal.x86_64-linux
ISO=$(cat result/nix-support/hydra-build-products | cut -f3 -d' ')
```

To burn onto USB disk /dev/sdX, to test on real hardware:

```
dd if=$ISO of=/dev/sdX
```

To run in Qemu as CD-rom:

```
qemu-system-x86_64 -cdrom $ISO
```
