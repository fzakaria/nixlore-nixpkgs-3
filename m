From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses: allow marking licenses as patent-encumbered
Date: Sat, 21 Nov 2026 23:24:21 +0000
Message-ID: <590298.rc4655519788@nixpkgs.nixlore.dev>
In-Reply-To: <590298.patch.47a3d4ff81f4@nixpkgs.nixlore.dev>
References: <590298@nixpkgs.nixlore.dev> <590298.patch.47a3d4ff81f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590298#discussion_r4655519788
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121232421.rvuTDyH-HQIH3EzgssRU44nZrlEPzXSPErB8csm9zgo@z>

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -235,6 +261,21 @@ let
> [...]
> +  # }
> +  allowPatentEncumberedPredicate = config.allowPatentEncumberedPredicate or (x: false);
> +
> +  # Check whether patent-encumbered packages are allowed and if not, whether the
> +  # package is patent encumbered and is not explicitly allowed by the
> +  # `allowPatentEncumberedPredicate` function.
> +  hasDeniedPatentEncumbrance =
> +    attrs: isPatentEncumbered attrs && !allowPatentEncumberedPredicate attrs;

For performance reasons, this should check `config.allowPatentEncumberedPredicate` only once, and return a function based on it.
