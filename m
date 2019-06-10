From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Mon, 10 Jun 2019 05:37:56 +0000
Message-ID: <62899.rc291884727@nixpkgs.nixlore.dev>
In-Reply-To: <62899@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r291884727
X-GitHub-Login: avh4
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

Wouldn't it be better to have elm-test and elm-verify-examples use patches on their own source code to remove the dependency on the npm elmi-to-json, instead of having them depend on a elmi-to-json with a patched binwrap?
