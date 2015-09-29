From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdk-pixbuf 2.31.7 does not build on Darwin
Date: Tue, 29 Sep 2015 17:30:25 +0000
Message-ID: <10136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10136
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat d77588d127d4916eba76a2d692184133263f7add upgraded gdk-pixbuf, but this version does not build on Darwin.  It fails with:

```
make  all-am
make[3]: Entering directory '/private/var/folders/4j/br7bdhjx4b384_snb2087gt00000gn/T/nix-build-gdk-pixbuf-2.31.7.drv-0/gdk-pixbuf-2.31.7/tests'
  CC       pixbuf-read.o
  CCLD     pixbuf-read
  CC       pixbuf-lowmem.o
  CCLD     pixbuf-lowmem
Undefined symbols for architecture x86_64:
  "___libc_free", referenced from:
      _record_bytes in pixbuf-lowmem.o
      _free in pixbuf-lowmem.o
  "___libc_malloc", referenced from:
      _malloc in pixbuf-lowmem.o
      _calloc in pixbuf-lowmem.o
      _realloc in pixbuf-lowmem.o
  "___libc_realloc", referenced from:
      _realloc in pixbuf-lowmem.o
ld: symbol(s) not found for architecture x86_64
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10136
