From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 23:06:23 +0000
Message-ID: <553364.rc4580655750@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580655750
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115230623.Uygy3mXXir8cKpTjqbX4fK-KKGsltafDPgVAby3Uv6w@z>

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

nix further has derivative numeric types `ints.between`, `port`, `u8`/`u16`/`u32`, `unsigned`, `positive`, `numbers.*` - their respective bounds can be propagated as well
