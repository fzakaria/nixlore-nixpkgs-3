From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sun, 24 Mar 2019 02:15:18 +0000
Message-ID: <58154.rc268415938@nixpkgs.nixlore.dev>
In-Reply-To: <58154.rc268386584@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.rc268386584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268415938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
> @@ -44,21 +45,20 @@ buildPythonPackage rec {
> [...]
>    checkInputs = [
>      tornado
>    ];
>  
> -  buildInputs = if isPy3k then [] else [
> +  buildInputs = [
> +    aiohttp
> +    aioresponses

Why did you mark this as resolved? Zeep still doesn't work on Python 2 with your proposal.
