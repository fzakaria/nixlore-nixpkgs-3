From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-ghc-travis: db63eb7f2ea -> 05926968f17
Date: Mon, 18 Jun 2018 20:03:19 +0000
Message-ID: <42171.c398177649@nixpkgs.nixlore.dev>
In-Reply-To: <42171@nixpkgs.nixlore.dev>
References: <42171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42171#issuecomment-398177649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42171&attempt_id=2e19e65e-5da5-4a17-b2f2-e42efe36b0de)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.packages.ghc822.multi-ghc-travis, haskell.packages.ghc843.multi-ghc-travis

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
