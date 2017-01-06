From: "djhshih" <djhshih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc5 and gcc6 cannot compile static binaries: undefined reference to __memcpy_chk
Date: Fri, 06 Jan 2017 21:41:41 +0000
Message-ID: <21630.c271015470@nixpkgs.nixlore.dev>
In-Reply-To: <21630@nixpkgs.nixlore.dev>
References: <21630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21630#issuecomment-271015470
X-GitHub-Login: djhshih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer.

Based on #18995, I confirmed that adding the disable hardening flag in the init script for `nix-shell`:
```
hardeningDisable = [ "all" ];
```
resolves problem 1: nixpkgs.gcc5 and nixpkgs.gcc6 cannot have fortify disabled.

But problem 2 still persists: nixpkgs.glibc.static is missing __memcpy_chk

In the example I gave, I can now compile `memcpy-static` and `memcpy-static-nofort` but not `memcpy-static-fort`:

```
$ git clone https://github.com/djhshih/glibc-memcpy-chk-bug memcpy
$ cd memcpy
$ nix-shell default.nix 
```

```
[nix-shell]$ make memcpy-static-fort
gcc -O2 -static -D_FORTIFY_SOURCE=2 -o memcpy-static-fort memcpy.c
/tmp/cc4Z3WfB.o: In function `main':
memcpy.c:(.text.startup+0x4c): undefined reference to `__memcpy_chk'
collect2: error: ld returned 1 exit status
make: *** [Makefile:29: memcpy-static-fort] Error 1
```

According to [this note](https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=132a1328eccd20621b77f7810eebbeec0a1af187), the undefined reference to `__memcpy_chk` problem in glibc should have been fixed in `glibc-2.22`, but `nixpkgs`' `glibc-2.24-static` still has this problem, while `glibc-2.24` from Archlinux does not ... Could it have something to do with one of the patches that Nix applies to `glibc-2.24`?
