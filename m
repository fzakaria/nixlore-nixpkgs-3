From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oath-toolkit fails to build
Date: Thu, 22 Feb 2018 09:21:58 +0000
Message-ID: <35326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35326
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
make[6]: Entering directory '/tmp/nix-build-oath-toolkit-2.6.2.drv-0/oath-toolkit-2.6.2/oathtool/gl'
  CC       c-ctype.lo
  CC       exitfail.lo
  CC       gettime.lo
  CC       malloca.lo
  CC       parse-datetime.lo
In file included from ./parse-datetime.y:37:0:
intprops.h:234:34: error: expected ')' before '(' token
    __builtin_add_overflow (a, b, (__typeof__ ((a) + (b)) *) 0)
                                  ^
In file included from xalloc.h:23:0,
                 from ./parse-datetime.y:71:
xalloc.h: In function 'xnmalloc':
xalloc-oversized.h:49:33: warning: null argument where non-null required (argument 3) [-Wnonnull]
 # define xalloc_oversized(n, s) __builtin_mul_overflow (n, s, (size_t *) NULL)
                                 ^
xalloc.h:106:7: note: in expansion of macro 'xalloc_oversized'
   if (xalloc_oversized (n, s))
       ^~~~~~~~~~~~~~~~
xalloc.h: In function 'xnrealloc':
xalloc-oversized.h:49:33: warning: null argument where non-null required (argument 3) [-Wnonnull]
 # define xalloc_oversized(n, s) __builtin_mul_overflow (n, s, (size_t *) NULL)
                                 ^
xalloc.h:119:7: note: in expansion of macro 'xalloc_oversized'
   if (xalloc_oversized (n, s))
       ^~~~~~~~~~~~~~~~
make[6]: *** [Makefile:1222: parse-datetime.lo] Error 1
[...]
make[1]: Leaving directory '/tmp/nix-build-oath-toolkit-2.6.2.drv-0/oath-toolkit-2.6.2'
make: *** [Makefile:346: all] Error 2
builder for ‘/nix/store/zjf19kr6nvmxphcbdljqynxarfid59vb-oath-toolkit-2.6.2.drv’ failed with exit code 2
```

### Steps to reproduce
Build something depending on oath-toolkit

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.4, NixOS, 18.03.git.385369e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - nixpkgs: `/nix/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35326
