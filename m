From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Fri, 30 Mar 2018 07:08:59 +0000
Message-ID: <38022.rc178243570@nixpkgs.nixlore.dev>
In-Reply-To: <38022.rc178238828@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.rc178238828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r178243570
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/wrapped.nix b/pkgs/applications/gis/qgis/wrapped.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, lib, fetchurl, openssl, python3Packages, makeWrapper, symlinkJoin
> +, qgis3-unwrapped
> +}:
> +with lib;
> +let
> +  # the python packages that should be included in the PYTHONPATH
> +  pythonInputs = with python3Packages;
> +    qgis3-unwrapped.pythonBuildInputs ++ [ chardet dateutil pyyaml pytz requests urllib3 ];

They are not hard dependencies otherwise the builds of the dependents would fail. Either upstream has forgotten to list their full dependencies, or they require "extras" of certain packages.
https://setuptools.readthedocs.io/en/latest/setuptools.html#declaring-extras-optional-features-with-their-own-dependencies
