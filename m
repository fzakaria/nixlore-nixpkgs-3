From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update php packages
Date: Sat, 03 Aug 2019 14:33:03 +0000
Message-ID: <65846.rc310353447@nixpkgs.nixlore.dev>
In-Reply-To: <65846.patch.22d179593cee@nixpkgs.nixlore.dev>
References: <65846@nixpkgs.nixlore.dev> <65846.patch.22d179593cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65846#discussion_r310353447
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -493,20 +493,41 @@ let
>      };
>    };
>  
> -  pthreads = assert (pkgs.config.php.zts or false); buildPecl rec {
> -    version = "3.1.5";
> +  pthreads = if isPhp73 then pthreads32-dev else pthreads32;
> +
> +  pthreads32 = assert (pkgs.config.php.zts or false); assert !isPhp73; buildPecl rec {

`assert (pkgs.config.php.zts or false);`
I don’t know how to make it work correctly
