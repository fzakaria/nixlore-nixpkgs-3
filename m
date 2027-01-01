From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 15:32:27 +0000
Message-ID: <553364.rc5117330757@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580645815@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580645815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5117330757
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101153227.UXuhcDmolEpVHwknjV1BLdIenRtGnZNHABYxOV14luU@z>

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

as with the other thread, given this makes an assumption about downstream reading of JSON Schema's 'SHOULD', we may want to ensure this is documented (if it hadn't been yet) or even offer a toggle so as to support both readings
