From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc-wrapper breaks building precompiled headers
Date: Tue, 25 Feb 2014 14:18:27 +0000
Message-ID: <1835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1835
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example:
```
$ g++ src/boost/assert.hpp 
/nix/store/zm4bhsm8lprkzvrjgqr0klfkvr21als4-glibc-2.17/lib/crt1.o: In function `_start':
(.text+0x20): undefined reference to `main'
collect2: ld returned 1 exit status
```
This happens because gcc-wrapper adds some linker flags, causing gcc to invoke the linker. Passing `-x g++` (which prevents gcc-wrapper from adding the linker flags) doesn't help due to a gcc bug <http://gcc.gnu.org/bugzilla/show_bug.cgi?id=41596>.

As a workaround, the following works:
```
$ NIX_GCC_WRAPPER_FLAGS_SET=1 NIX_LDFLAGS= g++ src/boost/assert.hpp
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1835
