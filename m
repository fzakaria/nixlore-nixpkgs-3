From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Fri, 17 Dec 2021 00:21:40 +0000
Message-ID: <21751.c996302634@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-996302634
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant, I think. This might be interacting badly with newer versions of autoconf-archive macros `AX_PROG_CC_FOR_BUILD` and `AX_PROG_CXX_FOR_BUILD`, which are picking up unwrapped compilers and causing broken aarch64 builds for packages such as `alsa-firmware` (#126413, #126462, #143521) and `singular`. To see why this only affects aarch64, compare the following `config.log` excerpts for x86_64 (for which the unwrapped binary is `x86_64-unknown-linux-gnu-gcc`)...
```
configure:17568: checking for x86_64-pc-linux-gnu-gcc
configure:17603: result: no
configure:17613: checking for gcc
configure:17634: found /nix/store/xiq6j4jsyj351p8q3yw9cg1hdqp9m685-gcc-wrapper-10.3.0/bin/gcc
configure:17645: result: gcc
...
configure:18368: checking whether the C compiler works
configure:18390: gcc -g -O2   conftest.c  >&5
configure:18394: $? = 0
configure:18444: result: yes
```
...and aarch64...
```
configure:17568: checking for aarch64-unknown-linux-gnu-gcc
configure:17589: found /nix/store/919j2hfysp5iwvd2ssqkaj5n519pkaik-gcc-9.3.0/bin/aarch64-unknown-linux-gnu-gcc
configure:17600: result: aarch64-unknown-linux-gnu-gcc
...
configure:18368: checking whether the C compiler works
configure:18390: aarch64-unknown-linux-gnu-gcc -g -O2   conftest.c  >&5
/nix/store/5rs0jfwgffx4cizpsn7ffhhisl22bxh0-binutils-2.35.2/bin/ld: cannot find crt1.o: No such file or directory
/nix/store/5rs0jfwgffx4cizpsn7ffhhisl22bxh0-binutils-2.35.2/bin/ld: cannot find crti.o: No such file or directory
collect2: error: ld returned 1 exit status
configure:18394: $? = 1
configure:18434: result: no
```
which causes the following error in a project that uses `AX_PROG_CC_FOR_BUILD`:
```
checking whether the C compiler works... no
configure: error: in `/build/source/omalloc':
configure: error: C compiler cannot create executables
See `config.log' for more details
```
On aarch64, here are the directory contents:
```
$ ls /nix/store/919j2hfysp5iwvd2ssqkaj5n519pkaik-gcc-9.3.0/bin
aarch64-unknown-linux-gnu-c++  aarch64-unknown-linux-gnu-gcc        aarch64-unknown-linux-gnu-gcc-ar  aarch64-unknown-linux-gnu-gcc-ranlib  cpp  gcc     gcc-nm      gcov       gcov-tool
aarch64-unknown-linux-gnu-g++  aarch64-unknown-linux-gnu-gcc-9.3.0  aarch64-unknown-linux-gnu-gcc-nm  c++                                   g++  gcc-ar  gcc-ranlib  gcov-dump

$ ls /nix/store/lmjarab5jydvmfng8zcqp40bcq0141z3-gcc-wrapper-9.3.0/bin
as  c++  cc  cpp  g++  gcc  ld  ld.bfd  ld.gold  strip
```
This probably affects any package that uses the most recent versions of the `AX_PROG_CC_FOR_BUILD` and `AX_PROG_CXX_FOR_BUILD` autoconf macros. I don't understand enough about autoconf to know why the old versions didn't suffer from this, though, but here's the [patch we apply to Singular to revert to older macro versions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/singular/use-older-ax-prog-cc-for-build.patch) (maybe [this particular bugfix](https://github.com/autoconf-archive/autoconf-archive/pull/207/commits/9c26407efb0322dda2c08fada6a67dde1c690e74) is relevant?).

@Ericson2314, if you do have time could you give me some advice on how to make those new autoconf-archive macro versions not pick up unwrapped compilers? Thanks in advance, and sorry for cold-pinging!

EDIT: To be clear, although the problem involves `AX_PROG_CC_FOR_BUILD`, the failure above happens on a non-cross aarch64 build.
