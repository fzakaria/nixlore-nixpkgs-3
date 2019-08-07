From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Wed, 07 Aug 2019 20:48:35 +0000
Message-ID: <65222.rc311756485@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.329a88efa781@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.329a88efa781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r311756485
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdbi-drivers/default.nix b/pkgs/development/libraries/libdbi-drivers/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0m680h8cc4428xin4p733azysamzgzcmv4psjvraykrsaz6ymlj3";
>    };
>  
> -  buildInputs = [ libdbi sqlite postgresql ] ++ optional (mysql != null) mysql.connector-c;
> +  buildInputs = [ libdbi sqlite postgresql ] ++ optional (mysql != null) libmysql;

`(mysql != null)` -> `(libmysql != null)`
