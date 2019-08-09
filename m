From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-format: 0.8.1 -> 0.8.2
Date: Fri, 09 Aug 2019 06:38:06 +0000
Message-ID: <66364.rc312345951@nixpkgs.nixlore.dev>
In-Reply-To: <66364.patch.4865c8c187b6@nixpkgs.nixlore.dev>
References: <66364@nixpkgs.nixlore.dev> <66364.patch.4865c8c187b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66364#discussion_r312345951
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-format.nix b/pkgs/development/compilers/elm/packages/elm-format.nix
> @@ -1,24 +1,28 @@
> [...]
> +    sha256 = "0ly37fszrfviwqgrww57ikdcr7i8lcpczhqm8xqp5s7mrlpdxv7z";
> +    rev = "ab3627cce01e5556b3fe8c2b5e3d92b80bfc74af";
>    };
>    postPatch = ''
> -    sed -i "s|desc <-.*||" ./Setup.hs
> -    sed -i "s|gitDescribe = .*|gitDescribe = \\\\\"0.8.1\\\\\"\"|" ./Setup.hs
> +    mkdir -p ./generated
> +    cat <<EOHS > ./generated/Build_elm_format.hs

I reworked the elm-format build scripts, so there's no longer a custom cabal setup.  Instead you just need to generate this file before building.
