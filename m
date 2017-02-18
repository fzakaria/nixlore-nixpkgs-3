From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: openssl: add ubuntu version symbols to openssl-steam
Date: Sat, 18 Feb 2017 19:00:40 +0000
Message-ID: <20721.c280867217@nixpkgs.nixlore.dev>
In-Reply-To: <20721@nixpkgs.nixlore.dev>
References: <20721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20721#issuecomment-280867217
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So no difference?

Indeed, there was no difference.

```
nix-build -A steamPackages.steam-runtime
nm -D result/lib/x86_64-linux-gnu/libcrypto.so.1.0.0 | grep OPENSSL_1
```
results in the same symbols you showed.

> Do you know if the game is 32-bit?

```
Wargame: ELF 32-bit LSB executable, Intel 80386, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux.so.2, for GNU/Linux 2.6.24, BuildID[sha1]=595f2525c683f3cd4d7f2a5b3336a4ba62121f3c, stripped
```
Note that other 32-bit games work fine.
