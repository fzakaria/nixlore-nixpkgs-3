From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zeep: Enable test suite for Python 3
Date: Sat, 23 Mar 2019 02:02:59 +0000
Message-ID: <58154.rc268377852@nixpkgs.nixlore.dev>
In-Reply-To: <58154.patch.ab930a4c5b2b@nixpkgs.nixlore.dev>
References: <58154@nixpkgs.nixlore.dev> <58154.patch.ab930a4c5b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58154#discussion_r268377852
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zeep/default.nix b/pkgs/development/python-modules/zeep/default.nix
> @@ -44,21 +45,20 @@ buildPythonPackage rec {
> [...]
> -
>    checkInputs = [
>      tornado
>    ];
>  
> -  buildInputs = if isPy3k then [] else [
> +  buildInputs = [
> +    aiohttp

See https://github.com/NixOS/nixpkgs/pull/58154/files#r268377714
