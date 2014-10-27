From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 27 Oct 2014 10:47:27 +0000
Message-ID: <4678.c60575261@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-60575261
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we actually used isolinux in the past, but we replaced it by GRUB to have a unified boot configuration. For instance, we can have memtest86 both on the ISO and on installed systems using the same memtest86 module, rather than needing separate memtest86 support for the ISO.

Maybe we can introduce some abstraction (say `boot.entries`) that could be implemented by boot loader modules like grub and syslinux and that could be used by modules like memtest86.
