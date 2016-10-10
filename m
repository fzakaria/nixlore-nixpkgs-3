From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang is slow on NixOS
Date: Mon, 10 Oct 2016 20:23:30 +0000
Message-ID: <19195.c252735897@nixpkgs.nixlore.dev>
In-Reply-To: <19195@nixpkgs.nixlore.dev>
References: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195#issuecomment-252735897
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Gentoo+Nix.

Gentoo's clang:

```
rasen@ashmalko ~/nixpkgs> time -p clang 1.c -o 1
real 0.05
user 0.03
sys 0.01
```

Nix gcc:

```
rasen@ashmalko ~/nixpkgs> nix build gcc
/nix/store/iw2br69qgvcwgq2klcsr7a05iwwx5hwh-gcc-wrapper-5.4.0
rasen@ashmalko ~/nixpkgs> time -p ./result/bin/gcc 1.c -o 1
real 0.05
user 0.03
sys 0.00
```

Nix clang:

```
rasen@ashmalko ~/nixpkgs> nix build clang
/nix/store/ljhps7xdrk4hn8x7fcn0nlqa9v6d49a7-clang-wrapper-3.7.1
rasen@ashmalko ~/nixpkgs> time -p ./result/bin/clang 1.c -o 1
real 0.43
user 0.40
sys 0.02
```

So the issue is not NixOS-specific.
