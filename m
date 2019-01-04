From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Fri, 04 Jan 2019 08:27:31 +0000
Message-ID: <53380.rc245235614@nixpkgs.nixlore.dev>
In-Reply-To: <53380.rc245224833@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.rc245224833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r245235614
X-GitHub-Login: HaoZeke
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

No the tests are passing, I am adding a commit using the new recommended testing mechanism with tox as described by the  [conan README](https://github.com/conan-io/conan#running-the-tests).
