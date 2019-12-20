From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imgaug: 0.3.0-patch
Date: Fri, 20 Dec 2019 05:21:06 +0000
Message-ID: <67494.rc360231406@nixpkgs.nixlore.dev>
In-Reply-To: <67494.rc360031274@nixpkgs.nixlore.dev>
References: <67494@nixpkgs.nixlore.dev> <67494.rc360031274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67494#discussion_r360231406
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imgaug/default.nix b/pkgs/development/python-modules/imgaug/default.nix
> @@ -1,30 +1,54 @@
> [...]
> +    imageio
> +    shapely
>    ];
>  
> -  # disable tests when there are no tests in the PyPI archive
> -  doCheck = false;
> +  checkPhase = ''
> +     python -m pytest ./test

Done.
