From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treq: 17.3.1 fixes
Date: Tue, 30 May 2017 11:33:58 +0000
Message-ID: <26222.rc119074506@nixpkgs.nixlore.dev>
In-Reply-To: <26222.rc119020669@nixpkgs.nixlore.dev>
References: <26222@nixpkgs.nixlore.dev> <26222.rc119020669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26222#discussion_r119074506
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treq/default.nix b/pkgs/development/python-modules/treq/default.nix
> @@ -33,13 +33,12 @@ buildPythonPackage rec {
> [...]
> +    rm -fv src/treq/test/test_treq_integration.py
> +  '';
> 
>    postBuild = ''
> -    ${coreutils}/bin/mkdir -pv treq
> -    ${coreutils}/bin/echo "${version}" | ${coreutils}/bin/tee treq/_version
> -    cd docs && ${gnumake}/bin/make html && cd ..
> +    tox -e docs

do always document why you run commands like these because its not obvious at all what it does.
