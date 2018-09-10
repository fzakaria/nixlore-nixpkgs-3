From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safe-money: Fix dependencies for safe-money-*
Date: Mon, 10 Sep 2018 11:50:24 +0000
Message-ID: <46479.c419885736@nixpkgs.nixlore.dev>
In-Reply-To: <46479@nixpkgs.nixlore.dev>
References: <46479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46479#issuecomment-419885736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46479&attempt_id=0a276724-9fdf-4531-9e30-8bcff0d2aaae)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.safe-money-aeson, haskellPackages.safe-money-store, haskellPackages.safe-money-cereal, haskellPackages.safe-money-serialise, haskellPackages.safe-money-xmlbf

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
