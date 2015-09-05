From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use bundled LLVM with Julia
Date: Sat, 05 Sep 2015 09:31:42 +0000
Message-ID: <9648.c137936055@nixpkgs.nixlore.dev>
In-Reply-To: <9648@nixpkgs.nixlore.dev>
References: <9648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9648#issuecomment-137936055
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Actually I've got a proper 32-bit build on x86_64 (according to `file` output), and after investigating more it looks like this should work:

https://github.com/JuliaLang/julia/blob/master/Make.inc#L436 says `MARCH=ARCH` by default, and `JULIA_CPU_TARGET=MARCH`. `ARCH` itself is derived from the first word in `gcc -dumpmachine` which should be right (we don't expose `x86_64` compiler for `i686` and otherwise).

https://github.com/JuliaLang/julia#architecture-customization implies (but non-explicitly) that builds are generic by default, Makefile seems to match this.
