From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv_32bit.gcc is broken, breaking e.g. virtualbox
Date: Tue, 05 Apr 2016 18:39:25 +0000
Message-ID: <14465.c205940295@nixpkgs.nixlore.dev>
In-Reply-To: <14465@nixpkgs.nixlore.dev>
References: <14465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14465#issuecomment-205940295
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, gcc produces a 32-bit executable but sets a 64-bit interpreter to it:

```
$ nix-build -Q -A stdenv_32bit.cc
$ ./result/bin/gcc -m32 ../tests/hello.c
$ file a.out 
a.out: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /nix/store/k2pbdqpql203amyi3rn8as5kwskkaqc1-glibc-multi-2.23/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped
```

I've got no idea why that would happen, especially in connection with merging that PR.
