From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package duplicate dependencies and overriding nixpkgs pkgs
Date: Thu, 02 Aug 2018 04:23:32 +0000
Message-ID: <44255.c409801465@nixpkgs.nixlore.dev>
In-Reply-To: <44255@nixpkgs.nixlore.dev>
References: <44255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44255#issuecomment-409801465
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I would want ideally.

A `default.nix`:

```nix
{ pkgs ? import ./pkgs.nix }:
  let
    pkgs_ = pkgs.override { ... };
  in
    # do stuff with pkgs_ including passing the pkgs_ into subderivations
    # import ./someotherderivation.nix { pkgs = pkgs_; }
```

Where the `pkgs.nix` is:

```nix
import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/650d8c93a16333e9390db0269327bd2d47f02fc7.tar.gz) {}
```

But since I cannot find a way to override while having pkgs, the only working example I can get is something that is passed as a parameter to the nixpkgs function:

```nix
{ pkgs ? import ./nixpkgs.nix { config = import ./overrides.nix; } }:
  # do stuff with pkgs
```

Where the `nixpkgs.nix` is:

```nix
import (fetchTarball https://github.com/NixOS/nixpkgs-channels/archive/650d8c93a16333e9390db0269327bd2d47f02fc7.tar.gz)
```

The problem with the above is that downstream derivations cannot pass their own pkgs without losing this specific derivation's overrides. Essentially the overrides becomes non-composable.
