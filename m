From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 05 Aug 2019 04:56:34 +0000
Message-ID: <43795.c518085725@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-518085725
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I've followed the instructions at  https://github.com/nh2/static-haskell-nix and i think I get the hand of it but it seems like e.g my desired package pandoc is not precompiled. I ran the following command:

```
NIX_PATH=nixpkgs=nixpkgs nix-env --dry-run --file survey/default.nix -iA haskellPackages.pandoc
```

Using the `--dry-run` or the `--prebuilt-only` flag showed me that It would have to be built locally and that the cache wouldn't provide this derivation for me.

I hope that having my `~/.config/nix/nix.conf` edited with:

```
trusted-substituters = https://cache.nixos.org https://static-haskell-nix.cachix.org
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= static-haskell-nix.cachix.org-1:Q17HawmAwaM1/BfIxaEDKAxwTOyRVhPG5Ji9K3+FvUU=
```

Is enough and so that my conclusion is correct..
