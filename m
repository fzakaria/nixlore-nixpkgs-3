From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update jupyter
Date: Thu, 08 Aug 2019 08:29:15 +0000
Message-ID: <65824.rc311914210@nixpkgs.nixlore.dev>
In-Reply-To: <65824.patch.f314fdb7a174@nixpkgs.nixlore.dev>
References: <65824@nixpkgs.nixlore.dev> <65824.patch.f314fdb7a174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65824#discussion_r311914210
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
> @@ -1,41 +1,33 @@
> [...]
>    };
>  
>    propagatedBuildInputs = [
>      pyyaml
>      nbformat
> -    testfixtures
> -  ];
> +  ] ++ lib.optionals isPy27 [ mock ]; # why they put it in install_requires, who knows

indeed very odd
