From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install wget on OS X due to nettle failing to compile
Date: Wed, 15 Aug 2012 21:02:44 +0000
Message-ID: <103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this output:

```
gcc -I.  -DHAVE_CONFIG_H -g -O2 -ggdb3 -Wno-pointer-sign -Wall -W   -Wmissing-prototypes -Wmissing-declarations -Wstrict-prototypes   -Wpointer-arith -Wbad-function-cast -Wnested-externs -fPIC  -fPIC -c aes-decrypt-internal.s
aes-decrypt-internal.asm:109:suffix or operands invalid for `push'
aes-decrypt-internal.asm:110:suffix or operands invalid for `push'
aes-decrypt-internal.asm:111:suffix or operands invalid for `push'
aes-decrypt-internal.asm:112:suffix or operands invalid for `push'
aes-decrypt-internal.asm:328:suffix or operands invalid for `pop'
aes-decrypt-internal.asm:329:suffix or operands invalid for `pop'
aes-decrypt-internal.asm:330:suffix or operands invalid for `pop'
aes-decrypt-internal.asm:331:suffix or operands invalid for `pop'
make[1]: *** [aes-decrypt-internal.o] Error 1
make[1]: Leaving directory `/private/tmp/nix-build-8l97dzcxdpi6ra3wry8rkkyv4mnbz5kc-nettle-2.4.drv-0/nettle-2.4'
make: *** [all] Error 2
builder for `/nix/store/8l97dzcxdpi6ra3wry8rkkyv4mnbz5kc-nettle-2.4.drv' failed with exit code 2
cannot build derivation `/nix/store/cvvzb3hhs3g9948md0ghw9p532ggnr6a-gnutls-3.0.22.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/4kswdvkcns1j7ck7lgrd3r2gzf38zhzj-wget-1.13.4.drv': 1 dependencies couldn't be built
error: build of `/nix/store/4kswdvkcns1j7ck7lgrd3r2gzf38zhzj-wget-1.13.4.drv' failed
```

Note that this exact some compiler error happens when I try to install
nixpkgs.haskellPackages_ghc742.ghcMod too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103
