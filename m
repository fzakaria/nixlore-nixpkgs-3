From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix php-config header file paths
Date: Fri, 14 Apr 2017 14:51:41 +0000
Message-ID: <24648.rc111583743@nixpkgs.nixlore.dev>
In-Reply-To: <24648.patch.b330329768cc@nixpkgs.nixlore.dev>
References: <24648@nixpkgs.nixlore.dev> <24648.patch.b330329768cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24648#discussion_r111583743
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -267,26 +262,40 @@ let
> [...]
>        postInstall = ''
>          cp php.ini-production $out/etc/php.ini
>        '';
>  
> +      postFixup = ''
> +        mkdir -p $dev/bin $dev/share/man/man1
> +        mv $out/bin/phpize $out/bin/php-config $dev/bin/
> +        mv $out/share/man/man1/phpize.1.gz \

~~Building php71 on NixOs master, for me there is no $out/share/man/man1/phpize.1.gz but a $out/php/man/man1/phpize.1 likewise for php-config~~
edit: nevermind -- it is allright
