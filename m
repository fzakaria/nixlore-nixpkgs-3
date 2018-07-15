From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sun, 15 Jul 2018 14:53:38 +0000
Message-ID: <43369.c405097249@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-405097249
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you upload the binaries somewhere?

@angerman 

* [`example-scotty-app-pkgsMusl.tar.gz`](https://github.com/NixOS/nixpkgs/files/2195781/example-scotty-app-pkgsMusl.tar.gz) `3.7 MB`
  built via `tar cf example-scotty-app-pkgsMusl.tar.gz $(NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/2c07921cff84dfb0b9e0f6c2d10ee2bfee6a85ac.tar.gz nix-build --no-link --arg strip false)/bin/example-scotty-app` [on this commit](https://github.com/nh2/static-haskell-nix/tree/0385197fa4d852cb5d711eda6c1b651aa5f688a6)
* [example-scotty-app-crossSystem.tar.gz](https://github.com/NixOS/nixpkgs/files/2195785/example-scotty-app-crossSystem.tar.gz) `19 MB`
  built via `tar cf example-scotty-app-crossSystem.tar.gz $(NIX_PATH=nixpkgs=https://github.com/dtzWill/nixpkgs/archive/7048fc71e325c69ddfa62309c0b661b430774eac.tar.gz nix-build --no-link --arg strip false)/bin/example-scotty-app` [on this commit](https://github.com/nh2/static-haskell-nix/tree/65743d738715cadf8fbef00ed8c5b13a3d46b0a4)

These have debugging symbols (`--arg strip false`) so you can easily compare them.
