From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Second attempt] php74: init at 7.4.0
Date: Mon, 25 Nov 2019 08:57:08 +0000
Message-ID: <73883.rc350052086@nixpkgs.nixlore.dev>
In-Reply-To: <73883.rc350037068@nixpkgs.nixlore.dev>
References: <73883@nixpkgs.nixlore.dev> <73883.rc350037068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73883#discussion_r350052086
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -254,14 +255,14 @@ let
> [...]
> +  pcs = assert !isPhp74; buildPecl {
>      version = "1.3.3";
>      pname = "pcs";
>  
>      sha256 = "0d4p1gpl8gkzdiv860qzxfz250ryf0wmjgyc8qcaaqgkdyh5jy5p";
>    };
>  
> -  pdo_sqlsrv = buildPecl {

in the master branch these packages are builded
```
nix build -f ./default.nix php72Packages.pdo_sqlsrv php73Packages.pdo_sqlsrv
ls -lah | grep sqlsrv
lrwxrwxrwx  1 user user   64 ноя 25 11:55 result -> /nix/store/cl38liqhl1kdrrrvgyg9npp0k08dn5bd-php-pdo_sqlsrv-5.6.1
lrwxrwxrwx  1 user user   64 ноя 25 11:55 result-1 -> /nix/store/iy5ii6dinijd1hl03y08giin3350mfy0-php-pdo_sqlsrv-5.6.1
```
