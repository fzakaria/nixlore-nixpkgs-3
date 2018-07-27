From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc8: 8.1 -> 8.2
Date: Fri, 27 Jul 2018 15:04:22 +0000
Message-ID: <44151.c408446342@nixpkgs.nixlore.dev>
In-Reply-To: <44151@nixpkgs.nixlore.dev>
References: <44151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44151#issuecomment-408446342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44151&attempt_id=9b9d6672-9f5b-4cf2-a624-a0af57bef8a8)

Attempted: gcc8

Partial log (click to expand)
```
  insn-conditions.md > tmp-emit.c
/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash ../../gcc-8.2.0/gcc/../move-if-change tmp-opinit.h insn-opinit.h
/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash ../../gcc-8.2.0/gcc/../move-if-change tmp-opinit.c insn-opinit.c
echo timestamp > s-opinit
build/genextract ../../gcc-8.2.0/gcc/common.md ../../gcc-8.2.0/gcc/config/i386/i386.md \
  insn-conditions.md > tmp-extract.c
/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash ../../gcc-8.2.0/gcc/../move-if-change tmp-emit.c insn-emit.c
building of '/nix/store/8zdi08pwdvph4ymjshd36pzr7bx9n7k5-gcc-8.2.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/x40s4rgi6l1y6csp118rcxmm4scym6n5-gcc-wrapper-8.2.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x40s4rgi6l1y6csp118rcxmm4scym6n5-gcc-wrapper-8.2.0.drv' failed
```
