From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport #50879
Date: Thu, 22 Nov 2018 14:03:32 +0000
Message-ID: <50880.c441040016@nixpkgs.nixlore.dev>
In-Reply-To: <50880@nixpkgs.nixlore.dev>
References: <50880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50880#issuecomment-441040016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50880&attempt_id=033b6e0d-62c0-45df-aea0-7748af1a1439)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghcjs84

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
