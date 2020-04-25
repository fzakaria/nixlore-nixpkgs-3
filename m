From: "joriatyBen" <joriatyBen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Sat, 25 Apr 2020 11:00:24 +0000
Message-ID: <61718.c619361384@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-619361384
X-GitHub-Login: joriatyBen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I removed all of `/boot` and then `nixos-rebuild boot`. I am not able to boot anymore without usb. If boot with usb i stuck at grub (GNU GRUB version 2.04 Minimal BASH-line editing is supported. ...).
At this point I tried:
`grub> set root=(hd1,gpt1)`
`grub> linux /efi/nixos/hash-linux-<number>-bzImage.efi .... root=LABEL=NIXOS_ISO` (i previously set this label to my usb)
`grub> initrd /efi/nixos/initrd-linux-<number> ....`
`grub> boot`
I end up at this problem https://github.com/NixOS/nixpkgs/issues/6265:
like
```
timed out waiting for device /dev/root, trying to mount anyway.
mounting /dev/root on /iso...
mount: mounting /dev/root on /mnt-root/iso failed: No such file or directory

An error occurred in stage 1 of the boot process, which must mount the root filesystem on /mnt-root' and then start stage 2. Press one of the following keys:
  r) to reboot immediately
  *) to ignore the error and continue
```
If I continue i end up in kernel panic.
Any ideas?

Update1: Found an old USB with nixos-19.03 with GRUB 2.02. Seems like the installer is working. rEFInd aint working. This means i have to totally fresh install nixos to upgrade it then to 20.03. which is not the optimal option, but ok! Keep you updated.

Update2: This actually could be an option too: https://gist.github.com/chris-martin/4ead9b0acbd2e3ce084576ee06961000
