From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:31:08 +0000
Message-ID: <553364.rc5119741353@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580645815@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580645815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119741353
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102003108.KlOWoUoVF4K4LrC4QRYvV7nGa9CrSdBUu6LjWKlMUSg@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +    ];
> +    assert isBool xExtensions;
> +    options:
> +    let
> +      ext = name: if xExtensions then "x-${name}" else name;
> +      nonStandardKeys = [
> +        "type"
> +        "default"

See https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119741271
