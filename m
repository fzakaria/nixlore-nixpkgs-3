From: "sheeldotme" <sheeldotme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clang 8 fails to build on MacOS Mojave
Date: Wed, 10 Apr 2019 01:46:34 +0000
Message-ID: <59241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59241
X-GitHub-Login: sheeldotme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building clang_8 results in:

/private/var/folders/f6/g6dgxl4j5_g8p5rq2t1plqnw0000gn/T/nix-build-clang-8.0.0.drv-0/clang/tools/extra/clangd/xpc/../xpc/Conversion.h:14:10: fatal error: 'xpc/xpc.h' file not found
#include <xpc/xpc.h>
         ^~~~~~~~~~~
1 error generated.

### Steps to reproduce

1. run: nix-env -iA nixpkgs.clang_8
2. wait until approximately 88%

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(sheelpatel): `"nixpkgs-19.09pre174594.0c0954781e2"`
 - nixpkgs: `/Users/sheelpatel/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59241
