From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 12:05:58 +0000
Message-ID: <553364.rc4585490827@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585490827
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116120558.8o0P9f-4CSwwul7FxVy3hEaoiogGKE_YywQ9VJXki10@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +            anyOf = flattenAnyOf (map (r: r.schema) results);
> +          };
> +          referenced = concatMap (r: r.referenced) results;
> +          defs = foldl' (acc: r: acc // r.defs) { } results;
> +        };
> +
> +        base =
> +          if hasInfix "int" name then

`strMatching` puts the regular expression into the name, making this infix-matching not very robust
