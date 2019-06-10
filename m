From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Mon, 10 Jun 2019 20:23:39 +0000
Message-ID: <62899.rc292175436@nixpkgs.nixlore.dev>
In-Reply-To: <62899.rc291884727@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev> <62899.rc291884727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r292175436
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -30,12 +39,25 @@ let
> [...]
> +            /*
> +            Node/NPM based dependecies can be upgraded using script
> +            `packages/generate-node-packages.sh`.
> +            Packages which rely on `bin-wrap` will fail by default
> +            and can be patched using `patchBinwrap` function defined in `packages/patch-binwrap.nix`.
> +            */
> +            elm-test = patchBinwrap [elmi-to-json] elmNodePackages.elm-test;
> +            elm-verify-examples = patchBinwrap [elmi-to-json] elmNodePackages.elm-verify-examples;

well, it would be possible for sure. In the end, it's a sort of tradeoff. This solution is likely to be cheaper to maintain going forward I guess.
