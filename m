From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.lektor: 2.3 -> 3.1.3
Date: Sun, 14 Apr 2019 17:03:04 +0000
Message-ID: <59353.rc275165625@nixpkgs.nixlore.dev>
In-Reply-To: <59353.rc274950409@nixpkgs.nixlore.dev>
References: <59353@nixpkgs.nixlore.dev> <59353.rc274950409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59353#discussion_r275165625
X-GitHub-Login: costrouc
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

With that this should be resolved and be ready for merge.
