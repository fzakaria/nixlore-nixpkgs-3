From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fs: 0.5.4 -> 2.1.1 refactor move to python-modules
Date: Sat, 13 Oct 2018 07:58:50 +0000
Message-ID: <48171.rc224952999@nixpkgs.nixlore.dev>
In-Reply-To: <48171.patch.7f613c8d4992@nixpkgs.nixlore.dev>
References: <48171@nixpkgs.nixlore.dev> <48171.patch.7f613c8d4992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48171#discussion_r224952999
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  checkInputs = [ nose pyftpdlib mock psutil ];
> +  propagatedBuildInputs = [ six appdirs pytz ]
> +    ++ pkgs.lib.optionals (!isPy3k) [ backports_os ]
> +    ++ pkgs.lib.optionals (!pythonAtLeast "3.6") [ typing ]
> +    ++ pkgs.lib.optionals (!pythonAtLeast "3.5") [ scandir ]
> +    ++ pkgs.lib.optionals (!pythonAtLeast "3.5") [ enum34 ];
> +
> +  patchPhase = ''

postPatch
