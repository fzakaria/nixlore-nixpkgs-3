From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pixman: Enable '--disable-arm-iwmmxt' on ARM
Date: Mon, 17 Aug 2015 13:22:32 +0000
Message-ID: <9294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9294
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build fails on ARMv6:

```
  CC       libpixman_iwmmxt_la-pixman-mmx.lo
pixman-mmx.c: In function 'mmx_fetch_x8r8g8b8':
pixman-mmx.c:3812:1: internal compiler error: Max. number of generated reload insns per insn is achieved (90)
```

This could be shortened with `lib.optional stdenv.isArm ...`, but the `if stdenv.isArm then ... else null` approach doesn't cause any recompilation on non-ARM, so I chose it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9294
base-commit: dc8755a42cba77ea88170f8d2045338c7e06e462
