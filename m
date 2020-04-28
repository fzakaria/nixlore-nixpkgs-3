From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Tue, 28 Apr 2020 18:23:15 +0000
Message-ID: <85950.c620776622@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-620776622
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find that `unsigaction32` only builds on 32bit, `unsigaction64` only on 64bit, and you can test i686 easily because it's all available under `pkgsi686Linux.aflplusplus`.

However, I can't get even a straightforward `afl-clang-fast` build based on this package to work for me:

```
[-] PROGRAM ABORT : Oops, failed to execute 'clang' - check your PATH
             Location : main(), afl-clang-fast.c:846
```

This is when I afl-build `yajl` by adding

```
  AFL_HARDEN="1";
  AFL_LLVM_LAF_SPLIT_SWITCHES="1";
  AFL_LLVM_LAF_TRANSFORM_COMPARES="1";
  AFL_LLVM_LAF_SPLIT_COMPARES="1";
  preConfigure = ''
    export CC=${aflplusplus}/bin/afl-clang-fast
  '';
```

to its attrs.
