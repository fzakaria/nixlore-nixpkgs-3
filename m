From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of bootstrap-tools for compatible architectures
Date: Thu, 28 Apr 2022 05:20:56 +0000
Message-ID: <51185.c1111757368@nixpkgs.nixlore.dev>
In-Reply-To: <51185@nixpkgs.nixlore.dev>
References: <51185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51185#issuecomment-1111757368
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But some of these are compatible architectures! We should only need to provide bootstrap tools for families of architectures.

One problem with this is that the current stdenv bootstrap builds a kind of Frankenstein-GCC.

The GCC it produces is compiled by itself (the usual stage1/stage2 thing that GCC does when it builds), but it is also statically linked against four libraries (libgmp, libmpfr, libisl, and libmpc) which are compiled *by the compiler from the bootstrap-tools*.

As a consequence of this, **the target of the bootstrap-tools compiler and the target of stdenv-gcc must be "linker compatible" with each other** in order for stdenv to bootstrap successfully.  You can't link 32-bit libraries into 64-bit binaries (AFAIK) even though the same CPU can execute both.  Nixpkgs cannot migrate itself across ABI changes.

I ran into this unpleasant problem while trying to make non-link-compatible ABI changes on powerpc64le (switching from the nonstandard IBM AIX long-double to the standard IEEE long-double) and got burned by this.

You might be able to get around this by bundling a cross-compiler (i.e. amd64-targeted gcc that runs on i386) into every bootstrap-files tarball, but at that point is it really any better than having two separate bootstrap-files?
