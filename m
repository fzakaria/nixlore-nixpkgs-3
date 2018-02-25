From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Makes iso image compatible with *wrong* UEFI.
Date: Sun, 25 Feb 2018 17:13:11 +0000
Message-ID: <35528.c368326221@nixpkgs.nixlore.dev>
In-Reply-To: <35528@nixpkgs.nixlore.dev>
References: <35528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35528#issuecomment-368326221
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, this will be confusing, but it will make it possible to boot the installation media in UEFI mode for those users.

This could be either:

  1. Merged as-is and then do what's proposed next.
  1. Wait until what's proposed next is implemented.

Ideally, what would happen is that the bootloader would use a different configuration when booted using that specific path, or somehow detect it was booted using this specific path. Then, it would be possible to add a parameter to the kernel, which in turn could be used in `nixos-generate-config` to add a (commented by default) line in `hardware-configuration.nix`, which would in turn let the bootloader install process install at that location if desired.

For this particular issue, there is no *good* one-size-fits-all solution as some users will be fine having NixOS' bootloader installed as the only boot option, some will want to to their own things, some would prefer to try to keep dual-boot working.

* * *

In the end, we cannot realistically hope motherboard manufacturers to fix firmwares. Buggy UEFI seem to be, sadly, the norm. This is especially true considering those motherboards are older, in this particular specimen, 2013.

> I mean, from anecdotal evidence, the only updates manufacturers do are for about a year or two after the release, and seem to change actually nothing. Once it's over that time, even if the part is still sold new, I have been told before that there won't be any more update as it's unsupported :confused:.

* * *

Alternatively, since I know this isn't necessarily the "cleanest" solution for anything, adding fixes for real-world warts, it may be enough to recomment a *custom build* of an USB image, using rEFInd, which also adds that rEFInd at that location. (The upstream usb image for rEFInd doesn't provide a program at that location.) This could be distributed and documented *somewhere* in the doc, just as [rEFInd is documented as useful for CD booting in UEFI mode](https://nixos.org/nixos/manual/#sec-uefi-installation).

This may be a safer bet, since it will allow booting the now-installed-but-inaccessible installation of NixOS using that USB drive. (And it may help fixing boot issues in other situations.)
