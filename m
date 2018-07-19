From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Enable new dtags in a way that works with binutils 2.30.
Date: Thu, 19 Jul 2018 03:30:26 +0000
Message-ID: <43531.c406143514@nixpkgs.nixlore.dev>
In-Reply-To: <43531@nixpkgs.nixlore.dev>
References: <43531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43531#issuecomment-406143514
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this for a commit message? (I'll change the commit after it's looked over.)

```
binutils: Enable new dtags in a way that works with binutils 2.30.

In 3027bca, binutils was upgraded from 2.28.1 to 2.30. However, in 2.30, the ldmain.c file
within binutils, which the nixpkgs new-dtags.patch file is meant to modify, was changed in
such a way that the patch no longer works. As a result, the new dtags are not actually
enabled, and binaries are built with RPATH set instead of RUNPATH, thereby preventing
LD_LIBRARY_PATH from overriding this built-in path. This change corrects this. The patch
file is no longer necessary because binutils's ldmain.c now sets link_info.new_dtags based
on the configuration flags.

This was probably not noticed immediately because, when the derivation is built with
nix-build, the fixupPhase runs patchelf --shrink-rpath.  patchelf converts any RPATH in the
binary into RUNPATH (unless --force-rpath is specified).  Of course, if the binary is built
without nix-build (such as in a nix-shell), this never occurs, and any RPATH in the binary
is left in place.
```
