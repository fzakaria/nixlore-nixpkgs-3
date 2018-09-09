From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix.perl-bindings: Fix build in 18.09
Date: Sun, 09 Sep 2018 12:56:02 +0000
Message-ID: <46419.c419714126@nixpkgs.nixlore.dev>
In-Reply-To: <46419@nixpkgs.nixlore.dev>
References: <46419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46419#issuecomment-419714126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46419&attempt_id=1cc41df8-9306-40c5-8bff-be63cfef5936)

The following builds were skipped because they don't evaluate on aarch64-linux: hydra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
