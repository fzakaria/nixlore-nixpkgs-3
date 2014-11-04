From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 04 Nov 2014 23:34:40 +0000
Message-ID: <4678.c61735043@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61735043
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, sorry. I haven't tested this on Unetbootin.
I have tested this on Qemu, like mentioned [here](https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-60534124). I was working on integrating these combinations into a testcase for Nix, but haven't finished that yet (still figuring out how things work/should work).

I've also tested this on real hardware:
- Asus laptop (i686) with CD-rom
- Asus laptop (i686) with USB
- Macbook Air (x86_64) with CD-rom and EFI
- Macbook Air (x86_64) with CD-rom and non-EFI (shows up as Windows)
- Macbook Air (x86_64) with USB and EFI

(I have to be honest that I'm not 100% sure the non-EFI was for Macbook Air CD-rom or Macbook Air USB, it only shows up for one of the two)

I don't have time tonight or tomorrow, but I'll try to be online on Thursday.

EDIT: It seems Unetbootin overwrites `syslinux.cfg` with its own. I guess the ISO has to be structured in such a way that it is compatible with Unetbootins version of syslinux.cfg. I guess reverting is the best option for the moment, since there isn't a obvious/easy fix for this.
