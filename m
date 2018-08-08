From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:49:56 +0000
Message-ID: <44657.rc208730982@nixpkgs.nixlore.dev>
In-Reply-To: <44657.rc208721554@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.rc208721554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r208730982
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

A big advantage of using `fetchpatch` is that it saves disk space on every checkout/download of Nixpkgs, i.e. on every computer of a Nix user.
