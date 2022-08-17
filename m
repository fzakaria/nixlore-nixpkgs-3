From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s.so is missing from glibc when cross compiling
Date: Wed, 17 Aug 2022 13:12:10 +0000
Message-ID: <40797.c1217992594@nixpkgs.nixlore.dev>
In-Reply-To: <40797@nixpkgs.nixlore.dev>
References: <40797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40797#issuecomment-1217992594
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled on it today as well. I think I vaguely understand why loss of `libgcc_s.so.1` happens. I'd say it's a bug. Native and cross builds should both have (or both not have) `libgcc_s.so.1`. As native does have it let's try to alight `cross` to it (unless it's too hard, then we can try the other way around).

The real project to provide `libgcc_s.so.1` is `gcc`. The reason we seem to copy the file into `glibc` is to fool `bootstrapTools` (and probably `gcc` itself) to workaround missing RPATHs for binaries and libraries. Let's ignore the complications and focus on `glibc`'s way to pull `libgcc_s.so` in.

Native case pulls `libgcc_s.so.1` in `glibc` derivation in `preInstall` from `${stdenv.cc.cc}/lib/libgcc_s.so.1`: https://github.com/NixOS/nixpkgs/blob/b3da007795a64366c1e5a20227ce0eac6bb16e91/pkgs/development/libraries/glibc/default.nix#L69-L76

A few notes:
- it always happens (regardless of bootstrap stages or not)
- it uses `gcc`'s `${stdenv.cc.cc}/lib/libgcc_s.so.1` path

Cross case goes a great length to break this mechanism. A few things I noticed:
- The path is invalid if `gcc` is a cross-compiler (`build != host`). The correct path would be something like `${stdenv.cc.cc}/${stdenv.hostPlatform.config}/lib/libgcc_s.so.1`
- `preInstall` is completely removed for `cross`: https://github.com/NixOS/nixpkgs/blob/b3da007795a64366c1e5a20227ce0eac6bb16e91/pkgs/development/libraries/glibc/common.nix#L295 (probably, out of fear to copy library for a wrong target?)
- [I'm not very certain here] Cross-built `glibc` (say, via `pkgsCross.aarch64-multiplatform.glibc` or via `pkgsCross.aarch64-multiplatform.stdenv.cc.libc`) both use `gcc` without shared library support. Thus `gcc` does not provide any `libgcc_s.so.1` at that stage.
- ~`make-bootstrap-tools` also assumes non-cross paths even for cross builds: https://github.com/NixOS/nixpkgs/blob/b3da007795a64366c1e5a20227ce0eac6bb16e91/pkgs/stdenv/linux/make-bootstrap-tools.nix#L130~ (uses cross-built gcc, that has `libgcc_s.so.1` in expected location)

I 'll try to tackle a few of these problems.
