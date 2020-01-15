From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellFor: Refactor for consistency and cross
Date: Wed, 15 Jan 2020 19:43:01 +0000
Message-ID: <76349.rc367070755@nixpkgs.nixlore.dev>
In-Reply-To: <76349.rc367070231@nixpkgs.nixlore.dev>
References: <76349@nixpkgs.nixlore.dev> <76349.rc367070231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76349#discussion_r367070755
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -477,10 +516,64 @@ stdenv.mkDerivation ({
> [...]
> +    #
> +    #    # Example use
> +    #    # Creates a shell with all of the dependencies required to build the "hello" package,
> +    #    # and with python:
> +    #
> +    #    > nix-shell -E 'with (import <nixpkgs> {}); \
> +    #    >    haskell.packages.ghc865.hello.envFunc { buildInputs = [ python ]; }'
> +    envFunc = { withHoogle ? false }:

I'm also unsure why env can't just use shellFor here? (and whether we can use envFunc here).
