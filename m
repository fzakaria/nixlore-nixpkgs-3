From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 1.6.0 -> 1.11.2
Date: Tue, 08 Jan 2019 22:48:31 +0000
Message-ID: <53380.rc246185887@nixpkgs.nixlore.dev>
In-Reply-To: <53380.rc246066987@nixpkgs.nixlore.dev>
References: <53380@nixpkgs.nixlore.dev> <53380.rc246066987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53380#discussion_r246185887
X-GitHub-Login: HaoZeke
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

Oh ok, in that case the tests fail. This is mostly because they have requirements not related to this package, like `cmake`, `pip`, `go` and friends. I am removing the test phase entirely. It works on any reasonable system but not in isolation. In any case, the archlinux AUR builds also seem to skip the test phase without any repercussions.
