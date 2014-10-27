From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Hawkthorne game to v0.12.0
Date: Mon, 27 Oct 2014 18:33:57 +0000
Message-ID: <4655.c60645897@nixpkgs.nixlore.dev>
In-Reply-To: <4655@nixpkgs.nixlore.dev>
References: <4655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4655#issuecomment-60645897
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the correct solution is to package tmx2lua, and make sure that the
makefile for Hawkthorne does not attempt to download it (may involve
further makefile patching).

On Mon, Oct 27, 2014 at 11:22 AM, Michael Raskin notifications@github.com
wrote:

> Build fails on x86_64-linux for me.
>
> As this is a non-fixed-output derivation, an attempt to download something
> is a bug per se.
>
> # nix-build '<nixpkgs>' -A hawkthorne
>
> these derivations will be built:
>   /nix/store/d7x9b4cgaq9kmkqq2sj1wvikrpparma6-hawkthorne-0.9.1.drv
> got EOF while expecting 8 bytes from remote side
> unable to open SSH connection to ‘nix@192.168.0.202’, trying other available machines...
> building path(s) ‘/nix/store/54qfv820xvv0a8g00pfhr7p7yb9cnxyj-hawkthorne-0.9.1’
> building /nix/store/54qfv820xvv0a8g00pfhr7p7yb9cnxyj-hawkthorne-0.9.1
> unpacking sources
> unpacking source archive /nix/store/gx4x57mkidrpais9lxk2jgwzs9p1299h-git-export
> source root is git-export
> patching sources
> applying patch /nix/store/wq2nyhgf684gz53vk5x1nywmpi93z8nl-makefile.patch
> patching file Makefile
> configuring
> no configure script, doing nothing
> building
> make flags: SHELL=/nix/store/j9z585f73bl8i5r0q9pvzwanc7xh5fns-bash-4.2-p51/bin/bash
> /nix/store/j9z585f73bl8i5r0q9pvzwanc7xh5fns-bash-4.2-p51/bin/bash: which: command not found
> building bin/tmx2lua
> mkdir -p bin
> curl -s -O -L http://hawkthorne.github.com/tmx2lua/downloads/tmx2lua.linux.tar
> make: **\* [bin/tmx2lua] Error 6
> builder for ‘/nix/store/d7x9b4cgaq9kmkqq2sj1wvikrpparma6-hawkthorne-0.9.1.drv’ failed with exit code 2
> error: build of ‘/nix/store/d7x9b4cgaq9kmkqq2sj1wvikrpparma6-hawkthorne-0.9.1.drv’ failed
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4655#issuecomment-60643510.
