From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Sun, 19 Nov 2017 01:27:58 +0000
Message-ID: <30484.c345484549@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-345484549
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the object file produced by rust that the staging `nm` fails to decode: [atomic_lock_free.0.o.gz](https://github.com/NixOS/nixpkgs/files/1485206/atomic_lock_free.0.o.gz)
```
$ gunzip atomic_lock_free.0.o.gz
$ nm atomic_lock_free.0.o
nm: atomic_lock_free.0.o: File format is ambiguous
nm: Matching formats: elf32-littlearm elf32-littlearm-symbian elf32-littlearm-vxworks
```
It works with the master `nm` or when the staging `nm` is called with `nm --target=elf32-little`.
