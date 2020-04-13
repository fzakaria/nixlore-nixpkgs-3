From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Mon, 13 Apr 2020 23:35:14 +0000
Message-ID: <66277.c613147832@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-613147832
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bgamari I'm looking at the official 8.10 ARM bindist https://downloads.haskell.org/~ghc/8.10.1/ghc-8.10.1-aarch64-deb9-linux.tar.xz (hopefully that is representative for what nix builds here) and wonder:

Each `libraries/` package contains `.o` files in addition to `.a` files. Are the `.o`s actually needed, or do the `.a`s include the `.o`s? Example for `text`:

```
   13.1 MiB [##########]  libHStext-1.2.3.2_p.a
    9.8 MiB [#######   ]  libHStext-1.2.3.2.a
    8.1 MiB [######    ]  HStext-1.2.3.2.p_o
    6.3 MiB [####      ]  HStext-1.2.3.2.o
    4.5 MiB [###       ]  libHStext-1.2.3.2-ghc8.10.1.so
```

Also,

```
229.1 MiB [#######   ]  libHSghc-8.10.1.a
```

what can possibly be in that thing that it's 230 MB in size?
