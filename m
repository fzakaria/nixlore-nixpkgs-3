From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.fastapi: 0.45.0 -> 0.49.0
Date: Fri, 28 Feb 2020 21:51:08 +0000
Message-ID: <81305.rc385939113@nixpkgs.nixlore.dev>
In-Reply-To: <81305.rc385833985@nixpkgs.nixlore.dev>
References: <81305@nixpkgs.nixlore.dev> <81305.rc385833985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81305#discussion_r385939113
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
> @@ -10,24 +11,34 @@
> [...]
> -    starlette
> +    (starlette.overridePythonAttrs (old: rec {
> +      version = "0.12.9";
> +      src = fetchurl {
> +        url = "https://github.com/encode/starlette/archive/${version}.tar.gz";
> +        sha256 = "0d3g44hajqmjlr46mf527algqf6a5zh7k7dssl6hwzqm71qr09jp";
> +      };
> +    }))

Thanks for reviewing. It's clear now that what I did won't work in Python environments.

Unfortunately, Fastapi is [completely broken](https://github.com/tiangolo/fastapi/issues/683#issuecomment-585931388) for starlette > 0.12.13. Thus, using the latest version (or anything > 0.12.13) of Starlette with Fastapi isn't a option. I have three choices,

 - revert the version of Starlette in Starlette's own default.nix to be something compatible (Fastapi is Starlette's only dependent)
 - leave this broken for now until fastapi works correctly with later versions of Starlette
 - remove fastapi from Nixpkgs until fixed properly

I think I'll go with the first one unless there's an objection.
