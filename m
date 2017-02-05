From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolor: init at 0.2.4
Date: Sun, 05 Feb 2017 14:09:42 +0000
Message-ID: <22462.rc99490016@nixpkgs.nixlore.dev>
In-Reply-To: <22462.rc99488180@nixpkgs.nixlore.dev>
References: <22462@nixpkgs.nixlore.dev> <22462.rc99488180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22462#discussion_r99490016
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -152,6 +152,32 @@ in {
>      };
>    };
>  
> +  ansicolor = buildPythonPackage rec {
> +    name = "ansicolor-${version}";
> +    version = "0.2.4";
> +
> +    src = pkgs.fetchurl{

@rasendubi: I changed to pypi. Interestingly, there are no tests in the pypi package of ansicolor. Therefore I bypassed the test problem. I've verified that the library still works by running its demos using 
`nix-shell -I nixpkgs=. --pure -p pythonPackages.ansicolor --command "python -m ansicolor.demos --color"`
