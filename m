From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 01:33:08 +0000
Message-ID: <53163.rc244653971@nixpkgs.nixlore.dev>
In-Reply-To: <53163.rc244653427@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.rc244653427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244653971
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/mods.nix b/pkgs/games/openra-mods/mods.nix
> @@ -0,0 +1,293 @@
> +{ fetchFromGitHub }:
> +
> +let
> +  extraPostFetch = ''
> +    sed -i 's/curl/curl --insecure/g' $out/thirdparty/{fetch-thirdparty-deps,noget}.sh
> +    $out/thirdparty/fetch-thirdparty-deps.sh

That is most unexpected, given that these exact lines appear in the `openra` package in nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/openra/default.nix#L24.
