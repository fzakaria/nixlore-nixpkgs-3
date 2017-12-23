From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Sat, 23 Dec 2017 21:51:18 +0000
Message-ID: <32629.rc158589781@nixpkgs.nixlore.dev>
In-Reply-To: <32629.rc158356607@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.rc158356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r158589781
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -330,18 +357,77 @@ stdenv.mkDerivation ({
> [...]
> +    find ${libDir}/ -type f -name '*.conf' -exec \
> +      remove-references-to -t ${docDir} "{}" \;
> +    ''}
> +
> +    ${optionalString (hasLibOutput && ! enableSeparateDataOutput) ''
> +    # Just like for doc output path in $out potentially landing in
> +    # *.conf, we have to also remove the data directory so that it
> +    # doesn't appear under data-dir field creating a cycle.

Good catch.
