From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grisbi: 1.0.2 -> 1.0.4
Date: Wed, 04 Jul 2018 08:35:34 +0000
Message-ID: <43009.c402406571@nixpkgs.nixlore.dev>
In-Reply-To: <43009@nixpkgs.nixlore.dev>
References: <43009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43009#issuecomment-402406571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43009&attempt_id=a3aaffd9-12aa-48d4-a041-720293e48105)

The following builds were skipped because they don't evaluate on x86_64-darwin: grisbi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
