From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix `hoogleLocal` and `hoogle.nix` WIP
Date: Tue, 08 Aug 2017 00:14:47 +0000
Message-ID: <27991.rc131794990@nixpkgs.nixlore.dev>
In-Reply-To: <27991.rc131743362@nixpkgs.nixlore.dev>
References: <27991@nixpkgs.nixlore.dev> <27991.rc131743362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27991#discussion_r131794990
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -347,6 +351,14 @@ stdenv.mkDerivation ({
> [...]
>  
> +    # TODO: ask why the split outputs are configurable at all?
> +    # TODO: include tests for split if possible
> +    # Given the haskell package, returns
> +    # the directory containing the haddock documentation.
> +    # `null' if no haddock documentation was built.
> +    # TODO: fetch the self from the fixpoint instead
> +    haddockDir = self: if doHaddock then "${docdir self.doc}/html" else null;

I’m not sure how this can be done. Something like

```nix
let getDocPath = drv: overrideCabal drv (drv: if drv.separateDocOutputPath then "$doc/share/doc" else "$out/share/doc" );
```

cannot be used from within `generic-builder.nix` since there is no `self`, circumventing the idea that the string is only defined in one place.
