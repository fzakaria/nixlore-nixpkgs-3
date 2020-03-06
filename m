From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: split into a lightweight version and a wrapper
Date: Fri, 06 Mar 2020 14:16:39 +0000
Message-ID: <81125.rc388926212@nixpkgs.nixlore.dev>
In-Reply-To: <81125.patch.9f46e2b2ce9a@nixpkgs.nixlore.dev>
References: <81125@nixpkgs.nixlore.dev> <81125.patch.9f46e2b2ce9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81125#discussion_r388926212
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1334,19 +1334,21 @@ in
> [...]
> +    meta = { inherit (cabal2nix-unwrapped.meta) name homepage license description platforms maintainers;};
> +    buildCommand = ''
> +      mkdir -p $out/bin
> +      ln -s ${cabal2nix-unwrapped}/share $out
> +      ln -s ${cabal2nix-unwrapped}/bin/hackage2nix $out/bin
> +      makeWrapper ${cabal2nix-unwrapped}/bin/cabal2nix $out/bin/cabal2nix \
>          --prefix PATH ":" "${nix}/bin" \
>          --prefix PATH ":" "${nix-prefetch-scripts}/bin"

I recommend this instead:
```
  --prefix PATH : "${lib.makeBinPath [ nix nix-prefetch-scripts ]}"
```

`makeBinPath` takes care of appending `/bin` and using the `bin` output if necessary
