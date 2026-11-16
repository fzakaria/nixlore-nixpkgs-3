From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 12:21:52 +0000
Message-ID: <553364.rc4585644484@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580645815@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580645815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585644484
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116122152.htMzZTiBd0Zu6s7GS2eiVJd-B2MyjHZITbDSfJrLy_E@z>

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

further, different uses of the schema may have different needs there: for rendering a hint about default behavior in a generated form, knowing that a value should be treated as markdown is helpful, while auto-complete in an IDE may opt to omit a markdown example.
