From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 01:12:11 +0000
Message-ID: <53163.rc244653427@nixpkgs.nixlore.dev>
In-Reply-To: <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.patch.de396e1cab57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244653427
X-GitHub-Login: veprbl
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

Fetching stuff during build is impure, so it can't be accepted to nixpkgs.
