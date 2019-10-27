From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylint: add setuptools
Date: Sun, 27 Oct 2019 18:53:18 +0000
Message-ID: <72117.rc339357826@nixpkgs.nixlore.dev>
In-Reply-To: <72117.rc339357653@nixpkgs.nixlore.dev>
References: <72117@nixpkgs.nixlore.dev> <72117.rc339357653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72117#discussion_r339357826
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint/1.9.nix b/pkgs/development/python-modules/pylint/1.9.nix
> @@ -13,7 +13,8 @@ buildPythonPackage rec {
>  
>    checkInputs = [ pytest pytestrunner pyenchant ];
>  
> -  propagatedBuildInputs = [ astroid six isort mccabe configparser backports_functools_lru_cache singledispatch ];
> +  propagatedBuildInputs = [ astroid six isort mccabe configparser backports_functools_lru_cache singledispatch ]
> +    ++ lib.optional (pythonOlder "3") setuptools;

30369cf7db5a7231a94ca28ea32e18b0365e46ec
