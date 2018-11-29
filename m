From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Upgrade and fix few broken python packages
Date: Thu, 29 Nov 2018 16:14:40 +0000
Message-ID: <51230.rc237553898@nixpkgs.nixlore.dev>
In-Reply-To: <51230.rc237544309@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev> <51230.rc237544309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230#discussion_r237553898
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quandl/default.nix b/pkgs/development/python-modules/quandl/default.nix
> @@ -1,27 +1,20 @@
> [...]
>    pyOpenSSL ? null, ndg-httpsclient ? null, pyasn1 ? null
>  }:
>  
>  buildPythonPackage rec {
> -  pname = "quandl";
> -  version = "3.2.1";
> -  sha256 = "0vc0pzs2px9yaqkqcmd2m1b2bq1iils8fs0xbl0989hjq791a4jr";
> +  pname = "Quandl";

`fetchPypi` failed because of the lowercase? Because on PyPI's side it seems https://pypi.org/project/quandl/ redirects to https://pypi.org/project/Quandl/ so it should not break the fetching.
Nix's naming guidelines suggest to use only lowercase, but if we have exceptions  for Python pkgs, Ruby pkgs, ... then the rule won't make much sense for contributors.
