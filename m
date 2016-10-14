From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchdata and fetchmulti
Date: Fri, 14 Oct 2016 12:16:46 +0000
Message-ID: <19540.rc83410485@nixpkgs.nixlore.dev>
In-Reply-To: <19540.patch.b4afb21e61b5@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev> <19540.patch.b4afb21e61b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540#discussion_r83410485
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdata/default.nix b/pkgs/build-support/fetchdata/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +#
> +# Which means that the attributes can now be imported
> +#
> +#    fetchdata (import ./source.nix);
> +#
> +# That's the whole point of this function.
> +#
> +{ fetcher ? "fetchurl", ... }@attrs:

Passing functions as strings seems really ugly to me...

Also, there is nothing in the `fetchdata` function specific to fetching. Rather it's a generic "call a function specified by the 'fetcher' argument". But such a function doesn't sound like a good idea to me. Why write `f { fetcher = "g"; args... }` when I can write `g args` directly?
