From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Wed, 21 Jan 2015 13:20:25 +0000
Message-ID: <4678.c70835050@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-70835050
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, Memtest86+ is added if `config.boot.loader.grub.memtest86.enable` is true. I can imagine this might need refactoring as well so that this all doesn't depend on options inside grub.

That said, the option isn't available in UEFI, which is the same as with the previous bootloader. I think this could work, but I still have to give it a go.
