From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treq: 17.3.1 fixes
Date: Tue, 30 May 2017 17:19:49 +0000
Message-ID: <26222.rc119161814@nixpkgs.nixlore.dev>
In-Reply-To: <26222.patch.50b0e5bfa1ab@nixpkgs.nixlore.dev>
References: <26222@nixpkgs.nixlore.dev> <26222.patch.50b0e5bfa1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26222#discussion_r119161814
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
> @@ -26,20 +20,27 @@ buildPythonPackage rec {
> [...]
> 
>    postBuild = ''
> -    ${coreutils}/bin/mkdir -pv treq
> -    ${coreutils}/bin/echo "${version}" | ${coreutils}/bin/tee treq/_version
> -    cd docs && ${gnumake}/bin/make html && cd ..
> +    # build documentation and install in $out
> +    tox -e docs
> +    cp -rv docs $out

Should they not go in a specific folder? Note that with Python packages we typically do not bother with the docs.
