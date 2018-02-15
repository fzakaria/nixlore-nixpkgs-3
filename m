From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Leftover -I${efivar}/include/efivar CFLAGS
Date: Thu, 15 Feb 2018 18:55:15 +0000
Message-ID: <35011.c366025957@nixpkgs.nixlore.dev>
In-Reply-To: <35011@nixpkgs.nixlore.dev>
References: <35011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35011#issuecomment-366025957
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably remove the hacks now:

```ShellSession
$ rg include/efivar
pkgs/tools/system/efibootmgr/default.nix
18:  NIX_CFLAGS_COMPILE = "-I${efivar}/include/efivar";

pkgs/os-specific/linux/firmware/fwupdate/default.nix
31:        export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${gnu-efi}/include/efi -I${efivar}/include/efivar -I${gnu-efi}/include/efi/$arch"
```
