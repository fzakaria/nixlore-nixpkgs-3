From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package Citrix Receiver 13.1
Date: Fri, 06 Nov 2015 00:20:41 +0000
Message-ID: <8458.c154241546@nixpkgs.nixlore.dev>
In-Reply-To: <8458@nixpkgs.nixlore.dev>
References: <8458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8458#issuecomment-154241546
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is now, this is the strace:

```
stat("/etc/localtime", {st_mode=S_IFREG|0444, st_size=3585, ...}) = 0
open("/etc/timezone", O_RDONLY)         = -1 ENOENT (No such file or directory)
stat("/etc/localtime", {st_mode=S_IFREG|0444, st_size=3585, ...}) = 0
open("/etc/localtime", O_RDONLY)        = 15
fstat(15, {st_mode=S_IFREG|0444, st_size=3585, ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fefd0fb7000
read(15, "TZif2\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\7\0\0\0\7\0\0\0\0"..., 4096) = 3585
close(15)                               = 0
munmap(0x7fefd0fb7000, 4096)            = 0
openat(AT_FDCWD, "/usr/share/zoneinfo", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=0x4} ---
+++ killed by SIGSEGV +++
Segmentation fault
```

This means the NIX_REDIRECTS part isn't working, and I have no idea why that would be the case. Any clues, @obadz or anyone else?

If I make a symlink, it works, actually, so we're getting close.
