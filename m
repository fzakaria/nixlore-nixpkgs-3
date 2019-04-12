From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.lektor: 2.3 -> 3.1.3
Date: Fri, 12 Apr 2019 15:12:05 +0000
Message-ID: <59353.rc274950409@nixpkgs.nixlore.dev>
In-Reply-To: <59353.patch.dec2bae7e850@nixpkgs.nixlore.dev>
References: <59353@nixpkgs.nixlore.dev> <59353.patch.dec2bae7e850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59353#discussion_r274950409
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
> @@ -12,35 +12,47 @@
> [...]
> +  ] ++ lib.optionals isPy27 [ functools32 ];
> +
> +  checkInputs = [
> +    pytest pytestcov pytest-mock pytest-pylint pytest-click
>    ];
>  
> -  LC_ALL="en_US.UTF-8";
> +  checkPhase = ''

Is this really necessary given that there is a `doCheck = false` lower down?

I think it could be removed since it is unused.
