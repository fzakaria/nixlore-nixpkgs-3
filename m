From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest: fix .pytest_cache, again
Date: Sat, 01 Sep 2018 10:33:49 +0000
Message-ID: <45898.rc214510251@nixpkgs.nixlore.dev>
In-Reply-To: <45898.rc214510155@nixpkgs.nixlore.dev>
References: <45898@nixpkgs.nixlore.dev> <45898.rc214510155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45898#discussion_r214510251
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
> @@ -29,7 +29,7 @@ buildPythonPackage rec {
>  
>    # Remove .pytest_cache when using py.test in a Nix build
>    setupHook = writeText "pytest-hook" ''
> -    postFixupHooks+=(
> +    postCheckHooks+=(

Yes, we would have to, unless we get https://github.com/NixOS/rfcs/pull/32. The other option is to set `PYTEST_ADDOPTS` again with `nocacheprovider`. This will, however, break packages that require it, so in those cases we would have to unset `PYTEST_ADDOPTS`.

Neither option is nice, but I prefer us to do what upstream documents, "the cache is created by default", even though it affects reproducibility and causes issues with `python.buildEnv`.
