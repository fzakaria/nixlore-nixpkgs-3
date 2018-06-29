From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Fri, 29 Jun 2018 07:16:03 +0000
Message-ID: <42619.rc199073029@nixpkgs.nixlore.dev>
In-Reply-To: <42619.patch.71a8aafbb8a2@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.patch.71a8aafbb8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r199073029
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchPypi, buildPythonPackage, base58, ecdsa, pycrypto, requests, six }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
