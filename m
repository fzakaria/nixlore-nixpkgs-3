From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 00:16:30 +0000
Message-ID: <65222.rc311812475@nixpkgs.nixlore.dev>
In-Reply-To: <65222.patch.edf389d92b06@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.patch.edf389d92b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r311812475
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13656,7 +13656,7 @@ in
>  
>    unixODBC = callPackage ../development/libraries/unixODBC { };
>  
> -  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers {});
> +  unixODBCDrivers = recurseIntoAttrs (callPackages ../development/libraries/unixODBCDrivers { libmysql = mariadb-connector-c_2_3; });

Why are you inconsistently referring to the package? Shouldn't it be `libmysql` everywhere?
