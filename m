From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.fastparquet: init at 0.2.1
Date: Mon, 25 Feb 2019 00:37:02 +0000
Message-ID: <56027.rc259651214@nixpkgs.nixlore.dev>
In-Reply-To: <56027.rc259621771@nixpkgs.nixlore.dev>
References: <56027@nixpkgs.nixlore.dev> <56027.rc259621771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56027#discussion_r259651214
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, buildPythonPackage, isPy3k, fetchPypi, numba, numpy, pandas,
> +pytestrunner, thrift }:
> +
> +buildPythonPackage rec {
> +  pname = "fastparquet";
> +  version = "0.2.1";
> +
> +  disabled = !isPy3k;

Documentation says that python 3 is a requirement: https://fastparquet.readthedocs.io/en/latest/install.html
