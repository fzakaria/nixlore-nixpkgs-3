From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.fastapi: 0.45.0 -> 0.49.0
Date: Fri, 28 Feb 2020 17:46:50 +0000
Message-ID: <81305.rc385833985@nixpkgs.nixlore.dev>
In-Reply-To: <81305.patch.cc2c47ee915b@nixpkgs.nixlore.dev>
References: <81305@nixpkgs.nixlore.dev> <81305.patch.cc2c47ee915b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81305#discussion_r385833985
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

not okay. this will cause issues if another package brings in starlette at latest. You should patch instead you want to patch the version.

You should be able to be within a major version, and not be broken (on packages that adhere to semver)

example:
https://github.com/NixOS/nixpkgs/blob/24720dd250cb26025d6dd5dbaf089d48f2493cb5/pkgs/development/python-modules/celery/default.nix#L14
