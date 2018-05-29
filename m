From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHCJS darwin fixes
Date: Tue, 29 May 2018 20:06:16 +0000
Message-ID: <41120.c392925612@nixpkgs.nixlore.dev>
In-Reply-To: <41120@nixpkgs.nixlore.dev>
References: <41120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41120#issuecomment-392925612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41120&attempt_id=eb8d2d46-e043-4eb8-ab9a-6cc60854a550)

The following builds were skipped because they don't evaluate on aarch64-linux: haskell.compiler.ghcjs, haskell.compiler.ghcjs82, haskell.compiler.ghcjs84

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
