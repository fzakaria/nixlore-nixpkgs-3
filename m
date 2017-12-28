From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 12:02:26 +0000
Message-ID: <33123.rc158934463@nixpkgs.nixlore.dev>
In-Reply-To: <33123.patch.7ccceeaccafc@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.patch.7ccceeaccafc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158934463
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, lib, python
> +, buildPythonPackage, fetchPypi, isPy3k
> +, filelock, protobuf, numpy, pytest, mock
> +, cupy, cudaSupport ? false
> +}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

`name` can be removed from `buildPython*` expressions
