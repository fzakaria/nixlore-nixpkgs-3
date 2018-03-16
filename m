From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.16 -> 1.37.34
Date: Fri, 16 Mar 2018 12:03:51 +0000
Message-ID: <35636.c373693408@nixpkgs.nixlore.dev>
In-Reply-To: <35636@nixpkgs.nixlore.dev>
References: <35636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35636#issuecomment-373693408
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer where should i try hardeningDisable?

seems the python executable was missing and therefore `emconfigure`'s internals fail. i might have `json_c` and `zlib` working.

i'm no facing:
```
make[3]: Entering directory '/tmp/nix-build-emscripten-libxml2-2.9.7.drv-0/libxml2-2.9.7/python'
Making all in .
make[4]: Entering directory '/tmp/nix-build-emscripten-libxml2-2.9.7.drv-0/libxml2-2.9.7/python'
  CC       libxml.lo
In file included from libxml.c:14:
In file included from /nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/include/python2.7/Python.h:58:
/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/include/python2.7/pyport.h:895:2: error: "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
#error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
 ^
1 error generated.
ERROR:root:compiler frontend failed to generate LLVM bitcode, halting
make[4]: *** [Makefile:623: libxml.lo] Error 1
```
