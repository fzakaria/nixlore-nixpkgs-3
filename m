From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Sun, 03 May 2020 08:26:14 +0000
Message-ID: <86496.c623074031@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-623074031
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I've created an overlay that causes the hedgehog tests not to fail with `ulimit -v 8388608`:

```nix
let
  nixpkgs-src = builtins.fetchTarball {
    # nixos-unstable as of 2020-05-03.
    url = "https://github.com/NixOS/nixpkgs/archive/ab3adfe1c769c22b6629e59ea0ef88ec8ee4563f.tar.gz";
    sha256 = "sha256:1m4wvrrcvif198ssqbdw897c8h84l0cy7q75lyfzdsz9khm1y2n1";
  };

  my-overlay = self: super: {
    haskell = super.haskell // {
      compiler = super.haskell.compiler // {
        ghc865 = super.haskell.compiler.ghc865.override {
          disableLargeAddressSpace = true;
        };
      };
    };

    myHaskellPackages = super.haskellPackages.override {
      overrides = hask-self: hask-super: {
        hedgehog = hask-super.hedgehog.overrideAttrs (_: {
          preCheck = "ulimit -v 8388608"; # limit vram to 8gb
        });
      };
    };
  };

  nixpkgs = import nixpkgs-src { overlays = [ my-overlay ]; };
in
nixpkgs.myHaskellPackages.hedgehog
```

I had to override `haskell.compiler.ghc865` directly.

Note that the following did **not** work:

```nix
let
  nixpkgs-src = builtins.fetchTarball {
    # nixos-unstable as of 2020-05-03.
    url = "https://github.com/NixOS/nixpkgs/archive/ab3adfe1c769c22b6629e59ea0ef88ec8ee4563f.tar.gz";
    sha256 = "sha256:1m4wvrrcvif198ssqbdw897c8h84l0cy7q75lyfzdsz9khm1y2n1";
  };

  my-overlay = self: super: {
    myHaskellPackages = super.haskellPackages.override {
      overrides = hask-self: hask-super: {
        ghc = hask-super.ghc.override {
          disableLargeAddressSpace = true;
        };

        hedgehog = hask-super.hedgehog.overrideAttrs (_: {
          preCheck = "ulimit -v 8388608"; # limit vram to 8gb
        });
      };
    };
  };

  nixpkgs = import nixpkgs-src { overlays = [ my-overlay ]; };
in
nixpkgs.myHaskellPackages.hedgehog
```

Although I'm not sure why your `hedgehog_ghc865_disableLargeAddressSpace_alt` from https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-623058124 doesn't work.  I had expected it would work.
