From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod: "Unrecognized option --help, try --help"
Date: Fri, 22 May 2015 17:43:53 +0000
Message-ID: <7926.c104724421@nixpkgs.nixlore.dev>
In-Reply-To: <7926@nixpkgs.nixlore.dev>
References: <7926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7926#issuecomment-104724421
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how that could be possible: the package is marked broken. Any attempt to install it gives the following result:

```
$ nix-env -iA haskellPackages.ghc-mod
error: Package ‘haskell-ghc-mod-5.2.1.2’ in ‘/home/simons/.nix-defexpr/pkgs/development/haskell-modules/hackage-packages.nix:52243’ is marked as broken, refusing to evaluate.
For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.
For `nix-env` you can add
  { allowBroken = true; }
to ~/.nixpkgs/config.nix.
```
