From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.fastapi: 0.45.0 -> 0.49.0
Date: Fri, 13 Mar 2020 04:47:33 +0000
Message-ID: <81305.rc392028595@nixpkgs.nixlore.dev>
In-Reply-To: <81305.rc385833985@nixpkgs.nixlore.dev>
References: <81305@nixpkgs.nixlore.dev> <81305.rc385833985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81305#discussion_r392028595
X-GitHub-Login: jonringer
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

reverting is fine, just unfortunate. I think this is reasonable.
