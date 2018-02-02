From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: fix build
Date: Fri, 02 Feb 2018 18:49:04 +0000
Message-ID: <34537.rc165727123@nixpkgs.nixlore.dev>
In-Reply-To: <34537.patch.d834ae3cbbda@nixpkgs.nixlore.dev>
References: <34537@nixpkgs.nixlore.dev> <34537.patch.d834ae3cbbda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34537#discussion_r165727123
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -1,8 +1,8 @@
> [...]
>  , capstone, paramiko, pip, psutil
> -, pyelftools, pypandoc, pyserial, dateutil
> -, requests, tox, pandoc, unicorn, intervaltree }:
> +, pyelftools, pyserial, dateutil
> +, requests, tox, unicorn, intervaltree }:
>  
>  buildPythonPackage rec {
>    version = "3.11.0";

Please get rid of the `name` in the `pwntools` derivation.
