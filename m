From: "MoritzMaxeiner" <MoritzMaxeiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pbkbfd: Use getdelim instead of fgets
Date: Sun, 09 Jul 2017 17:32:23 +0000
Message-ID: <27258.c313933720@nixpkgs.nixlore.dev>
In-Reply-To: <27258@nixpkgs.nixlore.dev>
References: <27258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27258#issuecomment-313933720
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Truncation occurs because of strlen(), which getdelim() solves by reporting the number of bytes it read.

Thanks, I overlooked that; this is a good argument for replacing the `fgets`+`strlen` pair with `getdelim`, though as I said, I haven't used this (in a long time) and unless someone else still does you should just drop the whole thing (and keep it from bitrotting further).

> Presumably, the strength of the derived key would be unaffected by truncation, but it seems recovering the key could accidentally become easier.

No, because the derived key is used exclusively for accessing an [already encrypted LUKS volume](https://github.com/NixOS/nixpkgs/commit/09f9af17b46c8c6dad4df82214afa9f0b15af3b9).

> As long as users never feed strange inputs to the program, there's no problem, but I think it's unfair to discount the potential (whether or not it's worth doing anything about it).

The input is retrieved [via explicit shell prompt at boot time](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L91) and [then fed into the program](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/luksroot.nix#L96) and you can't enter a null byte on the kernel tty (so you wouldn't use one when setting up the LUKS volume, anyway).
