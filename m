From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] elmPackages.{elm-test,elm-analyse..}: tooling additions and fixes
Date: Sun, 09 Jun 2019 18:28:23 +0000
Message-ID: <62899.rc291845427@nixpkgs.nixlore.dev>
In-Reply-To: <62899@nixpkgs.nixlore.dev>
References: <62899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62899#discussion_r291845427
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
> @@ -0,0 +1,7 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p nodePackages.node2nix
> +
> +set -eu -o pipefail
> +
> +rm -f node-env.nix
> +node2nix --nodejs-10 -i node-packages.json -o node-packages.nix -c node-composition.nix

similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/generate.sh
