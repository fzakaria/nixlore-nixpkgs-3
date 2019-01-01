From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: add Sanic HTTP Server (and dependencies)
Date: Tue, 01 Jan 2019 15:43:34 +0000
Message-ID: <53144.rc244640870@nixpkgs.nixlore.dev>
In-Reply-To: <53144.rc244639746@nixpkgs.nixlore.dev>
References: <53144@nixpkgs.nixlore.dev> <53144.rc244639746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53144#discussion_r244640870
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pythonOlder
> +, aiofiles, websockets, multidict, ujson, uvloop, httptools
> +}:
> +
> +let
> +  # Ideally, websockets 7.0 will be supported in the future, but
> +  # for now, sanic requires 6.x
> +  ws = websockets.overrideAttrs (_: {

Python cannot handle having multiple versions of a module in a single closure. If someone wants to build a Python env with this package, and another package that uses the other version of `ws`, they will get a collision. Now, one could say that is a risk/problem for the user whenever they compose such environment, but that would severely reduce the quality of the package set.
