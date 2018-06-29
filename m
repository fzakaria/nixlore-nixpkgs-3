From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Fri, 29 Jun 2018 07:15:56 +0000
Message-ID: <42619.rc199073016@nixpkgs.nixlore.dev>
In-Reply-To: <42619.patch.3ffca639a420@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.patch.3ffca639a420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r199073016
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/base58/default.nix b/pkgs/development/python-modules/base58/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchPypi, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
