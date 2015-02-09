From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 10:18:24 +0000
Message-ID: <6227.c73485456@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73485456
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @7c6f434c, that issue is important, but is it related to the problem we're discussing here? The build failure in https://github.com/NixOS/nixpkgs/issues/1424 was caused by the fact that `glibc` depends on `/bin/sh`, and the fix for that problems is to make `glibc`, like, _not_ depend on `/bin/sh`. Whether `/bin/sh` is present in the chroot environment or not is not a factor. If `glibc` would execute `sh` from `$PATH` instead of using a hard-coded path -- like Eelco suggested in https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-71630803 --, then those `pypy` builds would succeed just fine even if `/bin/sh` is present in the chroot environment. So while https://github.com/NixOS/nixpkgs/issues/1424 provides a strong incentive to take the dependency on `/bin/sh` out of `glibc`, IMHO, it does not provide a strong incentive to take `/bin/sh` out of chroot environments.

Anything using /bin/sh while LD_LIBRARY_PATH is set would trigger that
issue on next glibc update.
