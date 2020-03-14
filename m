From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python: introduce NIX_PYTHONPREFIX in order to set site.PREFIXES
Date: Sat, 14 Mar 2020 16:38:28 +0000
Message-ID: <82453.rc392601379@nixpkgs.nixlore.dev>
In-Reply-To: <82453.patch.753122388d00@nixpkgs.nixlore.dev>
References: <82453@nixpkgs.nixlore.dev> <82453.patch.753122388d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82453#discussion_r392601379
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -50,6 +51,14 @@ let
>      # };
>    };
>  
> +  integrationTests = lib.recurseIntoAttrs {
> +    # Before the addition of NIX_PYTHONPREFIX mypy was broken
> +    nix-pythonprefix-mypy = import ./tests/test_nix_pythonprefix {

Every interpreter has this set of tests. Therefore, don't use `pkgs.python3`. If it only works with `python3`, use something like `python.isPy3k` to restrict.
