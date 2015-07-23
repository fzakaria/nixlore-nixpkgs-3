From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: including syslimits.h fails if glibc is in build inputs
Date: Thu, 23 Jul 2015 08:57:21 +0000
Message-ID: <8962.c124026337@nixpkgs.nixlore.dev>
In-Reply-To: <8962@nixpkgs.nixlore.dev>
References: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962#issuecomment-124026337
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a problem with `NIX_CFLAGS_COMPILE`, unsetting them in the nix-shell for virtualbox fixed the problem.

This one is the problem: `-isystem /nix/store/rrn35v5334h8izc9g5qvzh81lf12f402-glibc-2.21/include` . It's the pkgsi686Linux.glibc .

Now it's weird.

OK x64: `nix-shell -A linuxPackages.virtualbox` . It has glibc include in the cflags.

FAIL x64: `nix-shell -A utillinux` . I added the same glibc include in the cflags.

FAIL x86: `nix-shell -A pkgsi686Linux.linuxPackages.virtualbox` .

FAIL x86: `nix-shell -A pkgsi686Linux.utillinux` . I added the same glibc include in the cflags.

So it seems that the x64 virtualbox build is lucky
