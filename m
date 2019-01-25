From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel: compilation fails when enabling BPFILTER
Date: Fri, 25 Jan 2019 07:44:11 +0000
Message-ID: <54567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54567
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On master cb14f1404a4d44c97f8c3003f075ae6a21cc9e63, when trying to compile a kernel with BPFILTER, compilation dies with

```
HOSTLD  net/bpfilter/bpfilter_umh
/nix/store/3xwc1ip20b0p68sxqbjjll0va4pv5hbv-binutils-2.30/bin/ld : ne peut trouver -lc
collect2: error: ld a retourné le statut de sortie 1
make[4]: *** [scripts/Makefile.host:99: net/bpfilter/bpfilter_umh] Error 1
make[3]: *** [../scripts/Makefile.build:546: net/bpfilter] Error 2
make[3]: *** Attente des tâches non terminées....
```

It doesn't really matter for me but I thought I would report it anyway.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54567
