From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] nixos: iso-image: use syslinux bootloader for USB booting support
Date: Tue, 04 Nov 2014 23:17:05 +0000
Message-ID: <4678.c61733154@nixpkgs.nixlore.dev>
In-Reply-To: <4678@nixpkgs.nixlore.dev>
References: <4678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4678#issuecomment-61733154
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work with unetbootin, tested on real hardware. Maybe it's better to revert for now, unless @bobvanderlinden is willing to work on this. I think this same problem might be related to #4828. It booted, but initrd could not find the nix store squashfs.
Also I wasn't able to add two deprecation of `gummiboot.timeout` and `grub.timeout` to `boot.loader.timeout`. `rename.nix` doesn't like multiple "from" mapped to the same "to".
