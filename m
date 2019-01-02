From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 02:28:17 +0000
Message-ID: <53163.rc244655704@nixpkgs.nixlore.dev>
In-Reply-To: <53163.rc244653125@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.rc244653125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244655704
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/mods.nix b/pkgs/games/openra-mods/mods.nix
> @@ -0,0 +1,293 @@
> [...]
> +let
> +  extraPostFetch = ''
> +    sed -i 's/curl/curl --insecure/g' $out/thirdparty/{fetch-thirdparty-deps,noget}.sh
> +    $out/thirdparty/fetch-thirdparty-deps.sh
> +  '';
> +
> +in [
> +  {

This can already be done by just importing `pkgs/games/openra-mods/default.nix`, which I would argue is just as common practice, but I agree a function is prettier.
