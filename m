From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 14:57:15 +0000
Message-ID: <553364.rc5117172889@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580655750@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580655750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5117172889
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101145715.XIyqxoxzV4eiXey7LRIkkuSGHGVP0Z0m8Zw1l3R_L7Y@z>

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

thanks, fair enough - split out to #610169 to get those in first then.
