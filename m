From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc should just be another library
Date: Tue, 23 May 2017 00:22:07 +0000
Message-ID: <26004.c303255241@nixpkgs.nixlore.dev>
In-Reply-To: <26004@nixpkgs.nixlore.dev>
References: <26004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26004#issuecomment-303255241
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavidEGrayson 

> Since libstdc++ is a component of GCC and I am not sure if you can compile it on its own

It's worth noting here that it _is_ possible to split the build process of GCC considerably further than even that. In particular, Exherbo has managed to split out all of the following into distinct packages:

- libatomic
- libcilkrts
- libgcc (for libgcc_s.so)
- libgfortran
- libgomp
- libquadmath
- libstdc++

All of these can be found in [this directory](http://git.exherbo.org/arbor.git/tree/packages/sys-libs) of the `arbor` repository; `gcc` itself (with `libgcov` still bundled, as well as `crt*.o` and `libgcc.a`) can be found [here](http://git.exherbo.org/arbor.git/tree/packages/sys-devel/gcc).

Exherbo _does_ still require rebuilding, however - the `threads` option on GCC requires the ability for the build process of the GCC package (in `libgcc.a`, I think) to link against the target libc, so one builds first without `threads`, then the target libc, then with `threads`. Building `libgcc.a` has not yet been factored out.
