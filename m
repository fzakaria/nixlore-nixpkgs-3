From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Mon, 27 Oct 2014 23:09:50 +0000
Message-ID: <4678.c60685759@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-60685759
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled bootable, efiBootable and usbBootable by default. It might be better to just remove these options and/or move the functionality to something like `make-iso9660-syslinux-image.nix` instead of `make-iso9660-image.nix`.

Edit: hmm, I had mistaken that the assertions (https://github.com/bobvanderlinden/nixpkgs/blob/e3409ae541c1f9f346224052d920c61b278c09a7/nixos/lib/make-iso9660-image.nix#L45) are in place. Bad idea to enable these by default (build fails).
