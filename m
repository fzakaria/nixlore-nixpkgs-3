From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 14:57:06 +0000
Message-ID: <31094.c343670742@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-343670742
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've refactored `python3.buildEnv` and added a `closePropagation` wrapper that sets `outputUnspecified = true` to all derivations it produces, and copied some of `buildEnv` logic to pick outputs to use in `postBuild`. Now it pulls in just one `dev` path, `glibc.dev`:


```
$ nix-build ~/Projects/nixpkgs/ -A ibus
/nix/store/9n9nls1z5fwcl6y0rv0i735win0v0ry8-ibus-1.5.17
$ nix-store -qR result | grep dev
/nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev
$ nix-store -q --tree result | grep -C 4 dev
|   |   +---/nix/store/3q48k4j5m95gsmnaajxmgr80rw6f4aij-xcb-util-0.4.0 [...]
|   +---/nix/store/a83mwdh3xla231kjk1w475awzyk1yhfq-libpng-apng-1.6.34 [...]
|   +---/nix/store/6b12yg3y7dbak7k99fxkz3n0fzaz0r0g-freetype-2.7.1 [...]
|   +---/nix/store/796cdc13vzh79c101j9x34llyxk0f93w-glibc-iconv-2.26-75
|   |   +---/nix/store/xd2mlzvlgmskbyyb33lz2vdq15k74xpr-glibc-2.26-75-dev
|   |       +---/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75 [...]
|   |       +---/nix/store/7vqbmwjv8acb3afqvd9bip13xh6f12ps-glibc-2.26-75-bin
|   |       |   +---/nix/store/mjx71lmnlf4psm9942djjcd8b56hyk8b-glibc-2.26-75 [...]
|   |       |   +---/nix/store/7vqbmwjv8acb3afqvd9bip13xh6f12ps-glibc-2.26-75-bin [...]
```

This can be better resolved when #30606 lands in, but fixing IBus is rather urgent, many Chinese and Japanese users depend on it.
