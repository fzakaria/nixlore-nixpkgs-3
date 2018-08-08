From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:20:20 +0000
Message-ID: <44657.rc208721554@nixpkgs.nixlore.dev>
In-Reply-To: <44657.patch.7e192a55e7f1@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.patch.7e192a55e7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r208721554
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-timeout/default.nix b/pkgs/development/python-modules/pytest-timeout/default.nix
> @@ -9,10 +9,16 @@ buildPythonPackage rec {
>    pname = "pytest-timeout";
>    version = "1.3.1";
>  
> +  # remove patch after version 1.3.1
> +  # assuming they fix installation on python 2.7 and 3.6
> +  # they have encoding issue
> +  patches = [ ./0001-open-encoding.patch ];

I think it's best to use `fetchpatch` with https://bitbucket.org/pytest-dev/pytest-timeout/commits/9de81d3fc57a71a36d418d4aa181c241a7c5350f/raw.
