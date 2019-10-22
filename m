From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Remove unused extraFlagsArray feature
Date: Tue, 22 Oct 2019 18:39:47 +0000
Message-ID: <69370.c545097841@nixpkgs.nixlore.dev>
In-Reply-To: <69370@nixpkgs.nixlore.dev>
References: <69370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69370#issuecomment-545097841
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, looks like you found a way to proceed.  Sorry to cause you some churn.

Yes, it looks like `--run 'set -- YOUR ARGS HERE "$@"'` works as a general replacement for `--run 'extraFlagsArray=(YOUR ARGS HERE)'`, and one that doesn't cause trouble for simpler uses of `makeWrapper` and `wrapProgram` the way `extraFlagsArray` did.

It looks like your wrappers end up coming out something like:
```
#! /nix/store/...-bash/bin/bash -e
export RUSTC_SYSROOT=${RUSTC_SYSROOT-'blah'}
[[ -z $RUSTC_SYSROOT || $* = *--sysroot* ]] || set -- --sysroot "$RUSTC_SYSROOT" "$@"
[[ -z $RUSTC_TARGET || $* = *--target* ]] || set -- --target "$RUSTC_TARGET" "$@"
[[ -z $RUSTC_FLAGS ]] || set -- $RUSTC_FLAGS "$@"
exec -a "$0" "/nix/store/.../bin/rustc" "$@"
```
This allows `RUSTC_FLAGS` from the wrapper's runtime environment to leak into the invocation of `rustc`, which in this case is both exactly what you want and exactly what it says on the tin -- it is not a surprise that `RUSTC_FLAGS` get passed to `rustc`.

Thanks for sharing your impact & fix!
