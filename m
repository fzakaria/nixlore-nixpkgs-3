From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Wed, 10 Jan 2018 03:50:35 +0000
Message-ID: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Instructions for testing this PR by making a disk image: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-415824735

*See PR [#26](https://github.com/NixOS/nixos-artwork/pull/26) of nixos-artwork*

#### Motivation for this change

The current artwork is old, wait that's not an issue, but it does use the older NixOS snowflake logo!

This PR is more of a technical workout of the details needed to review bootloader artwork. I am not an artist, this is why this is a sober refresh, using existing bits.

This PR is geared **towards the installation media**, I ***don't intend to change defaults*** or prevent choices for the end-user installation.

##### Advantages

 * The GRUB menu on HiDPI screens should be more readable.

#### Goals

1. Get this in 18.03 ☺

* * *

#### Discussion points

###### 1. ISOLINUX

ISOLINUX setup is a given, I don't think there's anything to review really. I have upgraded the default resolution to 800x600. ISOLINUX will fallback to text mode if it cannot change to 800x600.

On a technical note, I have chosen to keep to 4:3 aspect ratio since this will probably be much less frequently used on real hardware with 16:9 aspect ratio. The appearance targets mainly the VirtualBox use-case. Furthermore, seeing stretched 4:3 on 16:9 will be par-for-the-course for the users that will see it on real hardware.

  * ISOLINUX font can't be changed (afaik)

###### 2. systemd-boot (or lack thereof)

`systemd-boot` [Does not have any themeing capabilities](https://github.com/systemd/systemd/commit/7361099e4245ee31f6d70dc659d78fc533952893). This is the most contentious bit of this PR: *we need to move off of systemd-boot to prettify EFI boot*. This saddens me because *I have no ill intention against systemd-boot*, it seems to do its job perfectly, it just can't do the pretty pictures.

This is why there are the next points

###### 3. New UEFI bootloader for the installer image

This is something that will need to be evaluated with great care. Here are the solutions I know of.

###### ~~3.1. rEFInd~~

> **rEFInd will not be proposed for this change**, read on for the initial explanation, then why it won't be used.

[rEFInd](http://www.rodsbooks.com/refind/) is not a newcomer, it's a bootloader that I would like to think is a relatively underappreciated bootloader in the linux world. It has some good (but not great) themeing capabilities, as demonstrated by the proof-of-concept integration in the current PR.

It was marked as broken, I have fixed the package. This is something that ~~can be fast-tracked to master ASAP (I'll look into it).~~ has been fixed in master.

One disadvantage with refind is that it cannot (yet) be used as your general purpose EFI bootloader for your day-to-day usage NixOS experience. This may (unlikely) cause some expectation that refind can be used after the installation process.

Advantages of refind are that it has an excellent capability to scan existing volumes to allow booting from them. This could allow a NixOSinstaller image to boot an EFI bootloader present on the volume in case *something* happened. (This is currently not configured to work.) I'm giving a strong vote towards using refind for this specific reason: it may save your bacon one day.

  * rEFInd font has to be monospaced, limitation from rEFInd.

> *Verdict*
>
> Since it cannot be relied on for serial access, rEFInd will not be used.
>
> I will, though, still include it in the live image. rEFInd could be an additional option in the bootloader menu, unthemed, and used for its good capabilities in scanning volumes to find bootable EFI programs. It should thus be documented somewhere.

###### 3.2. grub

Nothing *yet* has been done, or worked on, but that's my next step: get something great for grub2. This means two things:

 * Usable background for the "simple" grub2 setup just like right now
 * More complex setup with a full-blown grub2 theme

Both of those **will** have to be done even if refind is used. Why do both? The first is an easy target, it will probably be much easier to get into 18.03. Furthermore, it will be necessary to keep the current "simple" way grub themeing work with nixos. Then, I'll need to look into properly getting themes working.

This options is probably *safer*, which I mean that the NixOS team probably has a much better understanding of how grub works. Grub would be used in the installer image only for the EFI boot. I'm pretty sure changing from ISOLINUX to grub would be a risky move, as bios boot is a bit more fragile. I think (haven't verified) that the hybrid iso image is a feature of isolinux anyway.

> Grub configuration has been done.
>
>   * Background image support in grub2, with default textual menu
>   * Full theme for grub2

* * *

#### What's it look like?

The important part!

##### ISOLINUX

![20180109214412](https://user-images.githubusercontent.com/132835/34754500-34815278-f58c-11e7-8800-e3f13bebed22.png)

##### ~~rEFInd~~

Show unused rEFInd theme

~~Main screen (with timeout)~~

![20180109214217](https://user-images.githubusercontent.com/132835/34754496-30dc006e-f58c-11e7-80be-a32e0d5a767e.png)

~~Submenu (F2 pressed)~~

![20180109214228](https://user-images.githubusercontent.com/132835/34754499-339bdc5c-f58c-11e7-8a65-631a95941d95.png)

##### GNU GRUB

![grub2-theme](https://user-images.githubusercontent.com/132835/35774454-115ca26e-093e-11e8-908d-aae241b33edf.png)

###### Things done

- Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - NixOS

###### Things to be done

 * Squash WIP commits intelligently

---

Fixes #22889

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33686
base-commit: 1b2cc51031a6334dcd8934e0584dd7b594217b85
