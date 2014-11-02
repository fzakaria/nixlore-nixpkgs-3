From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install with syslinux instead of grub
Date: Sun, 02 Nov 2014 15:39:30 +0000
Message-ID: <2845.c61411280@nixpkgs.nixlore.dev>
In-Reply-To: <2845@nixpkgs.nixlore.dev>
References: <2845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2845#issuecomment-61411280
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really relevant to your question directly, but at the moment you cannot configure boot entries for syslinux like you would with grub (or at least I haven't found so). @edolstra suggested [here](https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-60575261) to create an abstraction for the boot entries, so that they can be used in both syslinux and grub.

What you can see here https://github.com/bobvanderlinden/nixpkgs/blob/67a9901ccf353f4279e9e1d383134deb95207b4d/nixos/modules/installer/cd-dvd/iso-image.nix#L12 is that the syslinux configuration is embedded in the (upcoming) iso generation. I think you'll have to do something similar in your machine configuration.
