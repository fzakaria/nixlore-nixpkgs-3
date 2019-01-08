From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Tue, 08 Jan 2019 16:39:21 +0000
Message-ID: <53380.rc246066987@nixpkgs.nixlore.dev>
In-Reply-To: <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r246066987
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -57,24 +49,26 @@ in newPython.pkgs.buildPythonApplication rec {
> [...]
> +    future pygments mccabe deprecation tqdm
>    ];
>  
>    checkPhase = ''
>      export HOME="$TMP/conan-home"
>      mkdir -p "$HOME"
> -    nosetests conans.test
> +    tox conans.test

Don't use tox. Tox is a tool for testing with different Python versions, which is of no use to us. You can look up which tool tox will run in `tox.ini`.
