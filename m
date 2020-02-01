From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Sat, 01 Feb 2020 19:21:39 +0000
Message-ID: <79032.rc373797176@nixpkgs.nixlore.dev>
In-Reply-To: <79032.patch.e782ffd6308c@nixpkgs.nixlore.dev>
References: <79032@nixpkgs.nixlore.dev> <79032.patch.e782ffd6308c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79032#discussion_r373797176
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sphinxsearch/default.nix b/pkgs/servers/search/sphinxsearch/default.nix
> @@ -13,12 +13,17 @@ stdenv.mkDerivation {
> [...]
> +    "--with-mysql=${mariadb}/"
> +    "--with-libexpat"
>      "--enable-id64"
>    ];
>  
>    nativeBuildInputs = [
> -    pkgconfig
> +    pkgconfig expat

If you link with expat, then it should go to `buildInputs`?
