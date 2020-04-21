From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub efi fails on latest nixos-unstable
Date: Tue, 21 Apr 2020 22:17:19 +0000
Message-ID: <61718.c617442623@nixpkgs.nixlore.dev>
In-Reply-To: <61718@nixpkgs.nixlore.dev>
References: <61718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61718#issuecomment-617442623
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emptyflask in case it helps:

# Workaround for booting with GRUB `2.04`:

- Boot the NixOS installation image (or something else that has/is [rEFInd](https://www.rodsbooks.com/refind/)) via e.g. an USB stick
  - Select rEFInd in the [boot menu](https://user-images.githubusercontent.com/132835/35774454-115ca26e-093e-11e8-908d-aae241b33edf.png)
- Select `Boot Fallback boot loader from EFI`
- Now you should see the usual GRUB boot menu (with all NixOS generations, etc.)
- After a successful boot: Reverting to GRUB 2.02 should permanently fix the problem(?)

At least that worked for me (but: This is from my memory and online screenshots, therefore I might have missed some steps). I think these steps where posted in a related issue, but I didn't find the link again :o

# Regarding the GRUB regression (2.02 -> 2.04)

The issue is most likely hardware related. E.g. in my case `Boot Fallback boot loader from EFI` should boot the same EFI binary as without `rEFInd` (but I forgot to verify that last time). So this might actually be some weird issue during the transition to GRUB during the boot process (and therefore only affecting some devices).
