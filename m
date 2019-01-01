From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: add Sanic HTTP Server (and dependencies)
Date: Tue, 01 Jan 2019 14:54:49 +0000
Message-ID: <53144.rc244639746@nixpkgs.nixlore.dev>
In-Reply-To: <53144.patch.f91c0b06b325@nixpkgs.nixlore.dev>
References: <53144@nixpkgs.nixlore.dev> <53144.patch.f91c0b06b325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53144#discussion_r244639746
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

We can't have a different version of a package in `python-packages.nix` as that will result in collisions.
