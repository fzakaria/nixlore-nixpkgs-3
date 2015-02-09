From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 08:38:45 +0000
Message-ID: <6227.c73473640@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73473640
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Remove `/bin/sh` from the chroot environment.
>    
>    _Pro:_ I can't think of anything.

Pro: weird LD_LIBRARY_PATH-related failures on glibc updates go away.

These are chrooted Nix-on-NixOS build failures.

>   _Con:_ Some builds that currently succeed and generate working derivations would then require patching.
> 
> Are there any alternative suggestions? Further pros or cons that I missed?
