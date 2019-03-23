From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 08:11:35 +0000
Message-ID: <58154.rc268386584@nixpkgs.nixlore.dev>
In-Reply-To: <58154.patch.ab930a4c5b2b@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.patch.ab930a4c5b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268386584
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

I suggest conditionally adding these to `propagatedBuildInputs`:
```
++ lib.optionals isPy3k [ aiohttp aioresponses ]
```
