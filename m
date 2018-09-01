From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pytest: fix .pytest_cache, again
Date: Sat, 01 Sep 2018 10:28:28 +0000
Message-ID: <45898.rc214510155@nixpkgs.nixlore.dev>
In-Reply-To: <45898.patch.636b5c34da88@nixpkgs.nixlore.dev>
References: <45898@nixpkgs.nixlore.dev> <45898.patch.636b5c34da88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45898#discussion_r214510155
X-GitHub-Login: Mic92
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

At the moment we do not run this for most manual pytest check phases. Does this mean we have to add `runHook` to every python package with pytest now?
