From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Sat, 10 Mar 2018 23:29:25 +0000
Message-ID: <34361.rc173638292@nixpkgs.nixlore.dev>
In-Reply-To: <34361.rc164323793@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev> <34361.rc164323793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r173638292
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doitlive/default.nix b/pkgs/development/python-modules/doitlive/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "19i16ca835rb3gal1sxyvpyilj9a80n6nikf0smlzmxck38x86fj";
> +  };
> +
> +  propagatedBuildInputs = [ click ];
> +
> +  checkInputs = [ ipython ];

I tried, basically using
```
checkInputs = with python3Packages; [ pkgs.git ipython pytest ];
LC_ALL="en_US.UTF-8";
checkPhase = "pytest";
```
Still something like 20 tests were failing due to issues with ipython. Unfortunately could not get it to work. How important is the check phase for python packages?
