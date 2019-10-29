From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 0.7.2.1 -> 0.7.3
Date: Tue, 29 Oct 2019 08:41:51 +0000
Message-ID: <72219.r308343178@nixpkgs.nixlore.dev>
In-Reply-To: <72219@nixpkgs.nixlore.dev>
References: <72219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72219#pullrequestreview-308343178
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  gcc -DBINTOPKGLIBEXECDIR="\"../libexec/c-lightning\"" -Wall -Wundef -Wmissing-prototypes -Wmissing-declarations -Wstrict-prototypes -Wold-style-definition -Werror -Wno-maybe-uninitialized -std=gnu11 -g -fstack-protector -Og -I ccan -I external/libwally-core/include/ -I external/libwally-core/src/secp256k1/include/ -I external/jsmn/ -I external/libbacktrace/ -I external/libbacktrace-build -I external/libsodium/src/libsodium/include -I . -I/usr/local/include    -DSHACHAIN_BITS=48 -DJSMN_PARENT_LINKS  -DCOMPAT_V052=1 -DCOMPAT_V060=1 -DCOMPAT_V061=1 -DCOMPAT_V062=1 -DCOMPAT_V070=1 -DBUILD_ELEMENTS=1 -DBINTOPKGLIBEXECDIR="\"../libexec/c-lightning\""  -c -o bitcoin/varint.o bitcoin/varint.c
  devtools/sql-rewrite.py wallet/statements.po postgres > wallet/gen_db_postgres.c
  /nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23/bin/bash: devtools/sql-rewrite.py: /usr/bin/env: bad interpreter: No such file or directory
  make: *** [wallet/Makefile:49: wallet/gen_db_postgres.c] Error 126
  rm external/libwally-core/src/secp256k1/libsecp256k1.la
cannot build derivation '/nix/store/jjdbnhq1saq6lb6rlv35idskjnn3wsab-env.drv': 1 dependencies couldn't be built
```
