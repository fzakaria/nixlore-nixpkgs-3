From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update php packages
Date: Sun, 04 Aug 2019 07:51:25 +0000
Message-ID: <65846.rc310375168@nixpkgs.nixlore.dev>
In-Reply-To: <65846.rc310353447@nixpkgs.nixlore.dev>
References: <65846@nixpkgs.nixlore.dev> <65846.rc310353447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65846#discussion_r310375168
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

If enable ztsSupport (config.php.zts or true) need build pthreads. If (pkgs.config.php.zts or false) - disable build
