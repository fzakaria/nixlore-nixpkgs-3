From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Fri, 04 Jan 2019 07:18:55 +0000
Message-ID: <53380.rc245224833@nixpkgs.nixlore.dev>
In-Reply-To: <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.patch.efe4a6d205cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r245224833
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -62,13 +54,12 @@ in newPython.pkgs.buildPythonApplication rec {
> [...]
> -    future pygments mccabe deprecation
> +    future pygments mccabe deprecation tqdm
>    ];
>  
>    checkPhase = ''
>      export HOME="$TMP/conan-home"
>      mkdir -p "$HOME"
> -    nosetests conans.test

are tests failing now?
