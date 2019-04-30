From: "anpryl" <anpryl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] golangci-lint: 1.9.2 -> 1.16.0
Date: Tue, 30 Apr 2019 05:57:56 +0000
Message-ID: <58336.c487829126@nixpkgs.nixlore.dev>
In-Reply-To: <58336@nixpkgs.nixlore.dev>
References: <58336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58336#issuecomment-487829126
X-GitHub-Login: anpryl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting an error building this locally:
> 
> ```
> $ nix build --no-link --keep-going --max-jobs 8 --option build-use-sandbox true -f /yl/.cache/nix-review/pr-58336/build.nix
> hash mismatch in fixed-output derivation '/nix/store/xf54c6fwph4dip4mjqljnpj6mhbp0456-source':
>   wanted: sha256:0jq434hq56xb7r7pdjykxx8jxr107djzk24dwzhjs9ynqfdv9k4v
>   got:    sha256:1yzcfmrxyrxhq3vx13qm7czvhvdnaqay75v8ry1lgpg0bnh9pakx
> cannot build derivation '/nix/store/r94y9l6wd5vaycfnng3xyj6si38nm5jj-golangci-lint-1.16.0-go-modules.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/vg5k969mrxy4c83hg8bw5fxjdwbkalaf-golangci-lint-1.16.0.drv': 2 dependencies couldn't be built
> cannot build derivation '/nix/store/yprpzx5z6l9zk1ici9jmshk8wccm2px9-env.drv': 1 dependencies couldn't be built
> [0 built (1 failed), 13 copied (6.1 MiB), 1.5 MiB DL]
> error: build of '/nix/store/yprpzx5z6l9zk1ici9jmshk8wccm2px9-env.drv' failed
> https://github.com/NixOS/nixpkgs/pull/58336
> 1 package failed to build:
> golangci-lint
> ```
> 
> @GrahamcOfBorg build golangci-lint

Very strange behavior. Locally it was fine. Rebased on the newest master.
