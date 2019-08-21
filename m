From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xdis: 4.0.1 -> 4.0.3
Date: Wed, 21 Aug 2019 16:42:40 +0000
Message-ID: <67133.rc316287802@nixpkgs.nixlore.dev>
In-Reply-To: <67133.rc316144521@nixpkgs.nixlore.dev>
References: <67133@nixpkgs.nixlore.dev> <67133.rc316144521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67133#discussion_r316287802
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
> @@ -1,28 +1,35 @@
> [...]
> +  ];
> +
>    checkInputs = [ pytest ];
>    propagatedBuildInputs = [ six click ];
>  
>    checkPhase = ''
> -    make check
> +    pytest

because the pypi package no longer ships the `pytest` directory. See https://github.com/rocky/python-xdis/issues/51
