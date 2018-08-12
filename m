From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sun, 12 Aug 2018 18:33:24 +0000
Message-ID: <33686.c412362717@nixpkgs.nixlore.dev>
In-Reply-To: <33686@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#issuecomment-412362717
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of testing was done by two members of the community

 * @Infinisil https://logs.nix.samueldr.com/nixos/2018-08-11#1534030516-1534000954;
 * @LnL7 https://logs.nix.samueldr.com/nixos/2018-08-12#1534098357-1534097414;

The first end-user tests hit a couple bumps from the later changes:

 * No serial interface would kind-of break the menu (but it would actually still work)

This wasn't considered at first, because it worked here, but turns out grub sees serial interfaces on my test hardware devices, and sees one with the default qemu settings! You can use `-serial none` to test this.

This has been fixed.

The other main pain point would be how the menu can look on really-low resolutions, like some towers/workstations can show. This has been fixed by reducing the padding (in the last PR to nixos-artwork).

The changes *don't need this to be merged before this one*, I'm keeping it open until this is merged, in case there are other changes; the release tarball for the theme is already fixed to serve the right files.

With the newly-done user-testing, and having had an actual refresh of its state by fixing those small issues, I'd say LGTM.
