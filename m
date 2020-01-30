From: "drewboardman" <drewboardman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't load .so/.DLL for: /nix/store .... GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)
Date: Thu, 30 Jan 2020 18:03:12 +0000
Message-ID: <31846.c580379649@nixpkgs.nixlore.dev>
In-Reply-To: <31846@nixpkgs.nixlore.dev>
References: <31846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31846#issuecomment-580379649
X-GitHub-Login: drewboardman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @domenkozar,
>
> I am currently experiencing this very issue. I saw it first in relation to compiling aeson and now when compiling wreq.. either way the problem is the same:
>
> ```
> <command line>: can't load .so/.DLL for: /nix/store/z0b60y0khix9jb74ka56gw7b7n9s8awx-glibc-2.26-131/lib/libdl.so (/nix/store/z0b60y0khix9jb74ka56gw7b7n9s8awx-glibc-2.26-131/lib/libdl.so: symbol _dl_catch_error, version GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)
> ```
>
> I have tried all sort of things.. nuking `~/.stack` , updating to latest nixpkgs, then latest unstable, with and without stack integration. No dice.
>
> Thanks in advance!

What OS/distro are you running? I'm suspecting this has to do with using nix on a non-NixOS system. It seems like a linker error.
