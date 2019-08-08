From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 20:29:06 +0000
Message-ID: <65222.rc312228731@nixpkgs.nixlore.dev>
In-Reply-To: <65222.rc311812387@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev> <65222.rc311812387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#discussion_r312228731
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3758,7 +3758,7 @@ in {
>  
>    monotonic = callPackage ../development/python-modules/monotonic { };
>  
> -  MySQL_python = callPackage ../development/python-modules/mysql_python { };
> +  MySQL_python = callPackage ../development/python-modules/mysql_python { libmysql = pkgs.mariadb-connector-c_2_3; };

I meant why aren't we calling it `libmysql_2_3` (or more accurately `libmysqlclient_2_3`)?
