From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Mon, 22 Oct 2018 13:34:17 +0000
Message-ID: <46020.c431837249@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-431837249
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the `gcc` issue on this branch consistently now. I'm quite certain I found the reference in `bin/systemd-udevd` once (which weirdly enough didn't seem to be part of the RPATH, but rather following, according to `readelf --string-dump=.dynstr` output). I'm also pretty certain that the reference in `systemd-udevd` isn't in the systemd derivation, but rather appears after being copied and processed to `extra-utils`.

I'm now seeing the reference in `libudev.so.1`, which is there in the `systemd` derivation too, so the above might be irrelevant.

Anyway, I can't quite understand how the padding works, as the `old_rpath` tend to look like this:
>'$ORIGIN/:$ORIGIN/../shared:/nix/store/qf5z8hvvapnmj1i2pcl2zp0plq3c2cdh-libcap-2.25-lib/lib:...:XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX:/nix/store/73s0qx4fjf3bxns6byappvvyr7s9q8a2-systemd-239-lib/lib64:/nix/store/3v5r7fkrbkw2qajadvjbf6p6qriz9p1i-gcc-7.3.0-lib/lib'

Why is the padding sandwiched between actual paths? [`build_unix_rpath_args`](https://github.com/mesonbuild/meson/blob/0.48.1/mesonbuild/compilers/compilers.py#L1105) puts the padding on the end. So something else adds a bunch of extra stuff to the RPATH?

For reference, a typical case with meson-0.46 is something like this, so very little at the start of the RPATH (both cases come from building `systemd`). Not sure what's changed here, but it looks like systemd on unstable gets a lot fewer RPATH entries at the start, so the new_rpath was probably long enough to kill any full hashes avoiding the issue. 

> b'$ORIGIN/src/shared
XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
/nix/store/zb6fdd56ljzv8c6jdsbs79iwvxpslw70-systemd-239-lib/lib64
/nix/store/zb6fdd56ljzv8c6jdsbs79iwvxpslw70-systemd-239-lib/lib
/nix/store/hhsyfa5l26ys7m5c1j4fjsr3l323g83w-glibc-2.27/lib
/nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib/lib'
