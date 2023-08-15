From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run Grub2 on Apple Mac machines
Date: Tue, 15 Aug 2023 22:13:26 +0000
Message-ID: <30795.c1679690597@nixpkgs.nixlore.dev>
In-Reply-To: <30795@nixpkgs.nixlore.dev>
References: <30795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30795#issuecomment-1679690597
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :wave:,

A bit of a necro-bump, but let's try answering this:

> Should we [make] grub2 [...] create [a] copy in `EFI/boot/boot$arch.efi` as fallback? [Following what systemd-boot does]

(I took the liberty of distilling the question)

First, whatever the decision is here, it shouldn't be a grub-only thing. There is work being done into unifying the semantics of the different bootloadery bits. Though the question is still relevant:

> Do we install to the fallback location by default?

The answer is: It depends on whether or not we follow the UEFI spec faithfully or not by default.

> An EFI system partition that is present on a hard disk must contain an EFI defined directory in the root directory.
> All OS loaders and applications will be stored in subdirectories below EFI.
> The choice of the subdirectory name is up to the vendor, but all vendors must pick names that do not collide with any other vendor’s subdirectory name.
> This applies to [...] operating system vendors [...] and third party tool vendors, or any other vendor that wishes to install files on an EFI system partition.
> There may also be an optional vendor subdirectory called BOOT.
— 13.3.1.3 Directory Structure

Currently, AFAICT systemd-boot via `bootctl install` *may not be entirely compliant* as it will install to `/EFI/BOOT` also. It is unclear by the spec when an OS vendor *can* use `/EFI/BOOT` other than on a removable media. ([It is registered to *Unified EFI Forum, Inc.*](https://uefi.org/registry)  Especially when considering *“**must** pick names that do not collide with any other vendor’s subdirectory name”*. If any two vendors choose to use the default fallback location, it will conflict.

The whole goal here is that multiple operating systems must be able to co-exist. But with that said, the way that systemd-boot does it, *it would conflict with anything else assuming this can be used*, which may or may not be an issue. (The `bootctl install` command will AFAICT always replace the fallback bootloader location.)

So my opinion here is that *no* it shouldn't be the default, for any bootloader, but that yes, there should be a single option to turn on, and maybe better suggested for "if there are any issues booting".

IMO usage of `/EFI/BOOT` should be reserved to a user's conscious choice. Or at the very least never replaced (unless it is verifiably "owned" by the the vendor doing an update).

cc @RaitoBezarius for lanzaboote considerations
