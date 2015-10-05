From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Mon, 05 Oct 2015 21:20:21 +0000
Message-ID: <10215.c145671548@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145671548
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's another approach: handle things at the `ghcjs.withPackages` level. Then there wouldn't be a need to have another package set.

**The Problem:** GHCJS hardcodes a bunch of packages into itself. In order to avoid having `nix` derivations conflicting with that, `configuration-ghcjs.nix` [defines the packages as null](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghcjs.nix#L16), effectively defaulting to the built-in versions. However, that then causes the problem that `nixpkgs` has no information on the package versions and thus they can't be matched on the GHC side of things.

**The Idea:** So what if instead `configuration-ghcjs.nix` _did_ define derivations for the versions of all the packages built in to GHCJS? Then if any of those packages were passed to `ghcjs.withPackages` it would just ignore them (or print an error/warning). This way the `haskell.packages.ghcjs` package set would appear to contain the exact same packages to both GHC and GHCJS but under the hood it'd be using the GHCJS built-in packages when the compiler is GHCJS. Essentially to ensure compatibility between GHC and GHCJS you'd just use the same package set for both, which would hopefully be intuitive rather than confusing.

I'm in the middle of switching over to NixOS right now so I don't have a working development setup yet (and therefore can't prepare a PR right now) but here's a **(psuedo-code)** example:

```
# configuration-ghcjs.nix
...
aeson = overrideCabal super.aeson (drv: {
  version = "0.9.0.1";
  ...
});

withPackages = packages:
  let pkgs = filterOutGhcjsBuiltins packages
  in super.withPackages pkgs
```

```
# /home/user/project/server.nix
...
haskellPackages.mkDerivation {
  ...
  buildDepends = with haskell.packages.ghcjs; [
    aeson
    ...
  ];
}
```

```
# /home/user/project/client.nix
...
haskell.packages.ghcjs.mkDerivation {
  ...
  buildDepends = with haskell.packages.ghcjs; [
    aeson
    ...
  ];
}
```
