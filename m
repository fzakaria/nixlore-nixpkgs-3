From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Thu, 11 Jan 2018 02:29:29 +0000
Message-ID: <33686.c356805084@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-356805084
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Update ♯1*

 * systemd-boot has been (temporarily) put back in place.
 * rEFInd has been *added* to the image, bootable from systemd-boot's interface (explanations follow).

* * *

###### rEFInd from systemd-boot?

This is redundant for 99% of the installer image users, but this might help some users with buggy EFI implementations. I know I would have loved it in two separate occasions last year.

The specific scenario I know of is that some buggy EFI implementation can lose their configuration. I have two separate computers with distinct EFI implementation that have this flaw, (exhibited in different ways). In both cases, it is made worse in *not being able to manually add a path to the EFI boot options* from the firmware interface. With the default NixOS setup, it makes both those computers unbootable from the existing volumes. (Both implementation will boot the default `ESP:/EFI/boot/boot{arch}.efi` efi programs.) With rEFInd available on the installer image, this would have allowed me to plug in the drive, select the rEFInd option; rEFInd scans the volumes in the computer, finds the efi bootloader (in my case grubx64.efi) and allows me to select then boot it. This may also help a user boot NixOS if some other rude operating system decides to make itself the default option on EFI setup (and somehow break the NixOS entry).

Total cost of *adding* rEFInd:

  * A new entry in the boot menu (negligible)
  * 277K in the the installer image (small!)
  * Some maintenance of the rEFInd package in nixpkgs (keeping it buildable).
