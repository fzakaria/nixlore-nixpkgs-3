From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Sat, 18 Nov 2017 21:31:07 +0000
Message-ID: <30484.c345472766@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345472766
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken `rustc` tests for Linux on staging. The first failed build: https://hydra.nixos.org/build/64149296 . 

The test `run-make/atomic-lock-free` runs `rustc` with `--target=` `i686-unknown-linux-gnu`, `x86_64-unknown-linux-gnu`, `arm-unknown-linux-gnueabi` and runs `nm` for each output. The expected output looks like this:
```
atomic_lock_free.0.o:
00000000 T _ZN16atomic_lock_free10atomic_i1617h2e4fcd96500dd9adE
00000000 T _ZN16atomic_lock_free10atomic_i3217hf3342aa248394428E
…
nm: rust.metadata.bin: File format not recognized
nm: atomic_lock_free.0.bytecode.deflate: File format not recognized
```
i686 and x86_64 output is expected, but arm output is different and it fails the test:
```
nm: atomic_lock_free.0.o: File format is ambiguous
nm: Matching formats: elf32-littlearm elf32-littlearm-symbian elf32-littlearm-vxworks
nm: rust.metadata.bin: File format not recognized
nm: atomic_lock_free.0.bytecode.deflate: File format not recognized
```

/cc @vcunat
