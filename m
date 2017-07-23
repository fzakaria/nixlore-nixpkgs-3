From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linode-api: init at 4.1.1b2
Date: Sun, 23 Jul 2017 10:25:37 +0000
Message-ID: <27544.rc128915553@nixpkgs.nixlore.dev>
In-Reply-To: <27544.patch.12855b3d17d1@nixpkgs.nixlore.dev>
References: <27544@nixpkgs.nixlore.dev> <27544.patch.12855b3d17d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27544#discussion_r128915553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
> @@ -15,11 +15,16 @@ buildPythonPackage rec {
> [...]
>                               ++ stdenv.lib.optionals (!isPy3k) [ future ]
>                               ++ stdenv.lib.optionals (pythonOlder "3.4") [ enum34 ];
>  
> +  postPatch = (stdenv.lib.optionalString (isPy3k) ''
> +    sed -i -e '/"future",/d' setup.py
> +  '') + (stdenv.lib.optionalString (!pythonOlder "3.4") ''
> +    sed -i -e '/"enum34",/d' setup.py
> +  '');

The tests for python 3 still fail, while they are not executed for python2 (try building `pythonPackages3.linode-api`).
