From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fs: 0.5.4 -> 2.1.1 refactor move to python-modules
Date: Sat, 13 Oct 2018 13:31:38 +0000
Message-ID: <48171.rc224960279@nixpkgs.nixlore.dev>
In-Reply-To: <48171.rc224953036@nixpkgs.nixlore.dev>
References: <48171@nixpkgs.nixlore.dev> <48171.rc224953036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48171#discussion_r224960279
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    ++ pkgs.lib.optionals (!pythonAtLeast "3.5") [ scandir ]
> +    ++ pkgs.lib.optionals (!pythonAtLeast "3.5") [ enum34 ];
> +
> +  patchPhase = ''
> +    touch LICENSE
> +  '';
> +
> +  # UnicodeEncodeError: 'ascii' codec can't encode errors (40 / 1600) tests

I always forget that there is another python interpreter not called `python`.
