From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Thu, 29 Dec 2016 09:50:11 +0000
Message-ID: <21200.c269606079@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-269606079
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue *might* be caused by the fact that the generic Haskell builder cannot use `--enable-split-objs` on Darwin. Is there something like `ldd` on Darwin? I.e. could someone please check whether the `stack` binary on Darwin actually uses all those shared libraries? This is what the output on Linux looks like:

~~~
$ nix-shell -p stack --run 'ldd $(type -p stack)'
	linux-vdso.so.1 (0x00007ffcc39f4000)
	libz.so.1 => /nix/store/nlvp2f6p41k0bf3ymqkmsg2llqm19xwp-zlib-1.2.8/lib/libz.so.1 (0x00007f80c3d72000)
	libpthread.so.0 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libpthread.so.0 (0x00007f80c3b55000)
	libyaml-0.so.2 => /nix/store/fajxyfbvqqlwq9wbkzn7qg9fkcf3mcbp-libyaml-0.1.7/lib/libyaml-0.so.2 (0x00007f80c3936000)
	librt.so.1 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/librt.so.1 (0x00007f80c372e000)
	libutil.so.1 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libutil.so.1 (0x00007f80c3529000)
	libdl.so.2 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libdl.so.2 (0x00007f80c3325000)
	libgmp.so.10 => /nix/store/z658anjp1piihwl3z4q5pkvvkpdmc28r-gmp-6.1.1/lib/libgmp.so.10 (0x00007f80c3092000)
	libm.so.6 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libm.so.6 (0x00007f80c2d8d000)
	libc.so.6 => /nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/libc.so.6 (0x00007f80c29ef000)
	/nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00005627621a7000)
~~~
