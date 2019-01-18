From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Fri, 18 Jan 2019 03:47:47 +0000
Message-ID: <53170.c455418497@nixpkgs.nixlore.dev>
In-Reply-To: <53170@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#issuecomment-455418497
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the dtc update from 1.4.5 to 1.4.7 broke the build of U-Boot 2017.09, and I can't see an easy fix for it. I will probably end up adding an override to pin dtc to 1.4.5 for the Rock{Pro,}64 U-Boot builds, but for now I just added a revert for that commit in case anyone wants to test this PR.

Here is the error in case anyone has an idea of how to fix it:
```
In file included from ./tools/../lib/libfdt/libfdt.h:10:0,
                 from tools/../include/libfdt.h:1,
                 from tools/fdt_host.h:11,
                 from tools/imagetool.h:24,
                 from tools/aisimage.c:8:
/nix/store/yyfzjvpk0ij1ixb5hlaznin54sw2awpz-dtc-1.4.7/include/libfdt_env.h:71:30: error: conflicting types for 'fdt64_t'
 typedef uint64_t FDT_BITWISE fdt64_t;
                              ^~~~~~~
In file included from <command-line>:0:0:
././include/libfdt_env.h:19:16: note: previous declaration of 'fdt64_t' was here
 typedef __be64 fdt64_t;
                ^~~~~~~
In file included from ././include/libfdt_env.h:12:0,
                 from <command-line>:0:
/nix/store/yyfzjvpk0ij1ixb5hlaznin54sw2awpz-dtc-1.4.7/include/libfdt_env.h:91:24: error: expected ')' before 'x'
 static inline uint32_t fdt32_to_cpu(fdt32_t x)
                        ^
././include/compiler.h:71:9: error: expected ')' before '&' token
  ((((x) & 0xff000000) >> 24) | \
         ^
././include/compiler.h:71:23: error: expected ')' before '>>' token
  ((((x) & 0xff000000) >> 24) | \
                       ^
././include/compiler.h:71:30: error: expected ')' before '|' token
  ((((x) & 0xff000000) >> 24) | \
                              ^
/nix/store/yyfzjvpk0ij1ixb5hlaznin54sw2awpz-dtc-1.4.7/include/libfdt_env.h:95:23: error: expected ')' before 'x'
 static inline fdt32_t cpu_to_fdt32(uint32_t x)
                       ^
././include/compiler.h:71:9: error: expected ')' before '&' token
  ((((x) & 0xff000000) >> 24) | \
         ^
././include/compiler.h:71:23: error: expected ')' before '>>' token
  ((((x) & 0xff000000) >> 24) | \
                       ^
././include/compiler.h:71:30: error: expected ')' before '|' token
  ((((x) & 0xff000000) >> 24) | \
                              ^
/nix/store/yyfzjvpk0ij1ixb5hlaznin54sw2awpz-dtc-1.4.7/include/libfdt_env.h:100:24: error: expected ')' before 'x'
 static inline uint64_t fdt64_to_cpu(fdt64_t x)
                        ^
././include/compiler.h:76:9: error: expected ')' before '&' token
  ((((x) & 0xff00000000000000##sfx) >> 56) | \
         ^
././include/compiler.h:76:36: error: expected ')' before '>>' token
  ((((x) & 0xff00000000000000##sfx) >> 56) | \
                                    ^
././include/compiler.h:76:43: error: expected ')' before '|' token
  ((((x) & 0xff00000000000000##sfx) >> 56) | \
                                           ^
/nix/store/yyfzjvpk0ij1ixb5hlaznin54sw2awpz-dtc-1.4.7/include/libfdt_env.h:104:23: error: expected ')' before 'x'
 static inline fdt64_t cpu_to_fdt64(uint64_t x)
                       ^
././include/compiler.h:76:9: error: expected ')' before '&' token
  ((((x) & 0xff00000000000000##sfx) >> 56) | \
         ^
././include/compiler.h:76:36: error: expected ')' before '>>' token
  ((((x) & 0xff00000000000000##sfx) >> 56) | \
                                    ^
././include/compiler.h:76:43: error: expected ')' before '|' token
  ((((x) & 0xff00000000000000##sfx) >> 56) | \
                                           ^
make[1]: *** [scripts/Makefile.host:116: tools/aisimage.o] Error 1
make: *** [Makefile:1278: tools] Error 2
```
