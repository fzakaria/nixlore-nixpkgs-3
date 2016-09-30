From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake8: 2.5.4 -> 3.0.4
Date: Fri, 30 Sep 2016 12:28:35 +0000
Message-ID: <19104.rc81329129@nixpkgs.nixlore.dev>
In-Reply-To: <19104.patch.0675eb1b5d82@nixpkgs.nixlore.dev>
References: <19104@nixpkgs.nixlore.dev> <19104.patch.0675eb1b5d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19104#discussion_r81329129
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10510,15 +10510,24 @@ in modules // {
> [...]
>  
>      src = pkgs.fetchurl {
>        url = "mirror://pypi/f/flake8/${name}.tar.gz";
> -      sha256 = "0bs9cz4fr99r2rwig1b8jwaadl1nan7kgpdzqwj0bwbckwbmh7nc";
> +      sha256 = "03cpdrjxh0fyi2qpdxbbrmxw7whiq3xr3p958gr6yzghk34i1hml";
>      };
>  
>      buildInputs = with self; [ nose mock ];

I had to add `pytest` and `pytestrunner` when building in sandbox mode.

``` diff
- buildInputs = with self; [ nose mock ];
+ buildInputs = with self; [ nose mock pytestrunner pytest ];
```
