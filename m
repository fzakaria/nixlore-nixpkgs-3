From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylint: add setuptools
Date: Sun, 27 Oct 2019 18:49:24 +0000
Message-ID: <72117.rc339357653@nixpkgs.nixlore.dev>
In-Reply-To: <72117.patch.419e7a16601d@nixpkgs.nixlore.dev>
References: <72117@nixpkgs.nixlore.dev> <72117.patch.419e7a16601d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72117#discussion_r339357653
X-GitHub-Login: FRidh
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

no need for the optional because this version of pylint is only used for python2
