From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openssl broken on darwin
Date: Tue, 23 Feb 2016 23:36:32 +0000
Message-ID: <13401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13401
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- Kernel: Darwin yoneda.local 15.0.0 Darwin Kernel Version 15.0.0: Sat Sep 19 15:53:46 PDT 2015; root:xnu-3247.10.11~1/RELEASE_X86_64 x86_64
- Nix version: 1.10
- Nixpkgs version: 16.03pre-git
## openssl is broken on darwin

```
% nix-env -i openssl                                                                                                                                                            ✭
installing ‘openssl-1.0.2f’
these derivations will be built:
  /nix/store/bsr4hs13qnywhn03zcnfhybwyll53jn0-openssl-1.0.2f.drv
building path(s) ‘/nix/store/ljlwsz12xzychazgvrk0b6jj4vnxv9kq-openssl-1.0.2f-man’, ‘/nix/store/ryqsi5hxbdpkh8mn7mzzl1rn8cl6kas3-openssl-1.0.2f’
unpacking sources
unpacking source archive /nix/store/3sni74rpjihw3scr68q1267s4iyn06m6-openssl-1.0.2f.tar.gz
source root is openssl-1.0.2f
setting SOURCE_DATE_EPOCH to timestamp 1453989443 of file openssl-1.0.2f/tools/c_rehash
patching sources
applying patch /nix/store/k8vd1ipx16i7biim8h1hq6n4w53ih1xm-use-etc-ssl-certs.patch
patching file crypto/cryptlib.h
Hunk #1 succeeded at 81 with fuzz 1.
applying patch /nix/store/gsh35p2jcp7nvgmk8zskm2vw06hlzjrc-darwin-arch.patch
patching file Configure
Hunk #1 FAILED at 579.
1 out of 1 hunk FAILED -- saving rejects to file Configure.rej
builder for ‘/nix/store/bsr4hs13qnywhn03zcnfhybwyll53jn0-openssl-1.0.2f.drv’ failed with exit code 1
error: build of ‘/nix/store/bsr4hs13qnywhn03zcnfhybwyll53jn0-openssl-1.0.2f.drv’ failed
```

This problem is apparently introduced by  917ca8920da46b94867a01590423f66390a152c0 and cc2cec63007f6974130a7ba8a491761be5887528

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13401
