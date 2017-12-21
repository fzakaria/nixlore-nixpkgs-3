From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 21 Dec 2017 19:15:59 +0000
Message-ID: <32629.rc158356607@nixpkgs.nixlore.dev>
In-Reply-To: <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.patch.981458aaada0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r158356607
X-GitHub-Login: bennofs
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

this looks to me like it has potential for silently breaking packages: if a library needs access to data files and `enableSeparateDataOutput` is not set, we will brick the library, right? (because references will be replaced with non-existent files). 

Can we limit this to only `.conf` files, and have the build break in other cases?
