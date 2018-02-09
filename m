From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Fri, 09 Feb 2018 09:24:21 +0000
Message-ID: <34681.rc167176103@nixpkgs.nixlore.dev>
In-Reply-To: <34681.rc166788567@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.rc166788567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r167176103
X-GitHub-Login: jokogr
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

I think there is no need to move this, just leave the existing order or move the postman attribute.
