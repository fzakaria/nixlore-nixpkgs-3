From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foundry: 1.8.6 -> 1.11.0
Date: Wed, 23 Dec 2026 21:45:02 +0000
Message-ID: <590855.rc5038985229@nixpkgs.nixlore.dev>
In-Reply-To: <590855.patch.322139445d60@nixpkgs.nixlore.dev>
References: <590855@nixpkgs.nixlore.dev> <590855.patch.322139445d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590855#discussion_r5038985229
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223214502.GRkxYleqXkZKyvfTHpX4JnmnlFkFY3irMQz3wfB2HXk@z>

> diff --git a/pkgs/by-name/fo/foundry/package.nix b/pkgs/by-name/fo/foundry/package.nix
> @@ -17,18 +17,43 @@
> [...]
> +        exit 1
> +      fi
> +
> +      for crate in "$cargoDepsCopy"/source-git-*/tempo-chainspec-*; do
> +        cp ${tempoIdentity "mainnet" "sha256-XZakmOuroaTfsx9N4yDDMjqktcqyCd7F9wW3HtxyWkU="} "$crate/mainnet-network-identity.json"
> +        cp ${tempoIdentity "testnet" "sha256-wIVvzfPgpguSaTZjnLnFfGGaLrJQdlE+aNVn35x2KpU="} "$crate/testnet-network-identity.json"
> +      done
> +    '';

There's an easier way. The files are already downloaded by the `vendorStaging` checkout, we can simply copy them from there.

```suggestion
  # tempo-chainspec's build script searches its parent folders for these files, but vendoring drops them
  postPatch = ''
    cp ${finalAttrs.cargoDeps.vendorStaging}/git/*/{mainnet,testnet}-network-identity.json "$cargoDepsCopy"/
  '';
```
