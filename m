From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Thu, 03 Jan 2019 18:30:41 +0000
Message-ID: <53123.rc245090566@nixpkgs.nixlore.dev>
In-Reply-To: <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r245090566
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-common.nix b/pkgs/development/interpreters/python/build-python-package-common.nix
> @@ -24,7 +23,7 @@ attrs // {
>      export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
>  
>      pushd dist
> -    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache ${toString installFlags} --build tmpbuild
> +    ${python.pythonForBuild.pkgs.bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache ${toString installFlags} --build tmpbuild

N.B. this is fine, but won't need it once `bootstrapped-pip` is a `nativeBuildInput`.
