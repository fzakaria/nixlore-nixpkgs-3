From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support both efiInstallAsRemovable and canTouchEfiVariables
Date: Mon, 03 Jun 2019 07:51:21 +0000
Message-ID: <62585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62585
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Suppose you set:

```
boot.loader.grub.efiInstallAsRemovable = true;
boot.loader.efi.canTouchEfiVariables = true;
```

You'll get the following error when you run `nixos-rebuild`:

```
Failed assertions:
- If you wish to to use boot.loader.grub.efiInstallAsRemovable, then turn off boot.loader.efi.canTouchEfiVariables
```

However, it's often desirable to both:

* Install grub to `/boot/efi/EFI/NixOS-boot-efi`, setting a EFI boot entry to point to the `grubx64.efi` therein, *and*
* Install grub directly to `/boot/efi/EFI/Boot/bootx64.efi`.

Why do both? Because, between hardware quite often being stupid (I'm looking at you, MacBook), and other distros quite often trying to clobber EFI so they're guaranteed to boot instead of e.g. NixOS, it's nice to take a shotgun approach in attempts to ensure NixOS's boot loader takes precedence over all other OSes.

Currently I manually fiddle with my config, flipping the `true` to `false` where appropriate (and vice versa), and run `nixos-rebuild switch --install-bootloader` twice. That's kinda silly, though, when I *should* be able to specify in my configuration that I want both effects and have `nixos-rebuild` do the right thing.

The simplest solution I can think of to support this is to allow for users to specify:

```
boot.loader.grub.efiInstallAsRemovable = true;
boot.loader.efi.canTouchEfiVariables = true;
```

which would result in the grub installation running twice, once "as removable", and the second not so.

I'll assign this to myself, as I have an interest in seeing this implemented, and I suppose it can't be that difficult to support; however, I don't know *when* I'll be able to get around to it, so if someone wants to beat me to the punch, go for it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62585
