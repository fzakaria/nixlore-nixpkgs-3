From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Sat, 27 Oct 2018 17:19:44 +0000
Message-ID: <49158.rc228720095@nixpkgs.nixlore.dev>
In-Reply-To: <49158.rc228712235@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.rc228712235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r228720095
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -696,12 +696,16 @@ in {
> [...]
> +
>    aiohttp = callPackage ../development/python-modules/aiohttp { };
>  
>    aiohttp-cors = callPackage ../development/python-modules/aiohttp/cors.nix { };
>  
>    aiohttp-jinja2 = callPackage ../development/python-modules/aiohttp-jinja2 { };
>  
> +  aiohttp_remotes = callPackage ../development/python-modules/aiohttp_remotes { };

I did initially, but the name on Pypi is with an underscore. The package only works if `pname` uses an underscore. Is it still right to use a dash for the attribute name even so?
