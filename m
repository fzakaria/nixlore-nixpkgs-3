From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Wed, 07 Feb 2018 23:19:09 +0000
Message-ID: <34681.rc166788567@nixpkgs.nixlore.dev>
In-Reply-To: <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r166788567
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7790,15 +7790,17 @@ with pkgs;
> [...]
> -  pmccabe = callPackage ../development/tools/misc/pmccabe { };
> -
>    pkgconfig = callPackage ../development/tools/misc/pkgconfig {
>      fetchurl = fetchurlBoot;
>    };
>    pkgconfigUpstream = lowPrio (pkgconfig.override { vanilla = true; });
>  
> +  pmccabe = callPackage ../development/tools/misc/pmccabe { };

if you want to move this can you make it a separate commit?
