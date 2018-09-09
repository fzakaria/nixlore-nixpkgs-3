From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix.perl-bindings: Fix build in 18.09
Date: Sun, 09 Sep 2018 12:54:43 +0000
Message-ID: <46419.c419714052@nixpkgs.nixlore.dev>
In-Reply-To: <46419@nixpkgs.nixlore.dev>
References: <46419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46419#issuecomment-419714052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46419&attempt_id=52f27019-15e0-4e7c-beb4-a3e8db28bb97)

The following builds were skipped because they don't evaluate on x86_64-darwin: hydra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
