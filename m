From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 03 Feb 2015 22:32:45 +0000
Message-ID: <4678.c72750237@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-72750237
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman @vcunat It seems the current version of Memtest86+ (v5.01) is broken somehow. I've now used Memtest86 and things work like they should. I've also tried downgrading Memtest86+ to v4.20, which also worked in my single test in Qemu. So, for now I'm using memtest86 instead of memtest86+.

Can you retry the memtest to confirm it works for you too? (I presume it does)

@arno01 Thanks for the note. I've used the `EFIBOOT` label now for `efi.img`. Could you give a quick look to see whether it's indeed how it should be done? It's hard for me to actually test this, since my machines seem to boot fine with UEFI.
