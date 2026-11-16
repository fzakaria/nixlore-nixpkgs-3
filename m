From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 23:28:42 +0000
Message-ID: <553364.rc4593128925@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580655750@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580655750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4593128925
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116232842.cS1AUmT71H9oDhhAMmA6ZCbN-lRGwJVJMiDX20o8yV8@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          referenced = concatMap (r: r.referenced) results;
> +          defs = foldl' (acc: r: acc // r.defs) { } results;
> +        };
> +
> +        base =
> +          if hasInfix "int" name then
> +            mkLeaf {
> +              type = "integer";

I agree with that but unfortunately in `lib/types.nix` integer types like `ints.between 1 10` or `types.port` do not expose `.min` and `.max`, and I don't think we should hardcode them
