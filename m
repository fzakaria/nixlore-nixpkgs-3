From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Sat, 17 Mar 2018 16:09:31 +0000
Message-ID: <36882.c373931747@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-373931747
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you'd need two systems booting from a shared storage device

Isn't that only the case for `forceImportRoot`? `forceImportRoot` will force import any ZFS storage that happens to be connected at boot time, won't it?

I think an important question that hasn't been addressed here yet is: What are the **worst case** consequences of each default? 

With `forceImport* = false`, the worst case is that in (rare?) cases you could end up with a non-bootable system, which would have to be manually fixed. (Eg: by booting with `zfs_force=1`.)

With `forceImport* = true`, what bad things can happen? Will it only import unmounted pools? (stealing them from other systems and requiring manual intervention to return them) Or will it also import pools that are *currently mounted*, potentially resulting in catastrophic data loss?

Per the man page, 

              -f      Forces import, even if the pool appears to be potentially active.

which would seem to imply the later. @Infinisil are there any additional checks that would prevent pool corruption when using forceImport?

Anyway, if we are really trying to decide between an *inconvenient* default or a *dangerous* default, my vote is for the inconvenient default. :+1: 

FWIW I've been using both options set to false since at least December on 5 machines, with no issues. I reinstalled two or three of those machines and didn't need to use `zfs_force=1` even for the first boot.
