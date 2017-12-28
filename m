From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 04:20:20 +0000
Message-ID: <33123.rc158895661@nixpkgs.nixlore.dev>
In-Reply-To: <33123.patch.7ccceeaccafc@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.patch.7ccceeaccafc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158895661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chainer/default.nix b/pkgs/development/python-modules/chainer/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, pkgs, lib
> +, python, buildPythonPackage, fetchPypi
> +, numpy, cudaSupport ? false
> +}:
> +
> +with pkgs;
> +with python.pkgs;

Instead of using `python.pkgs`, it is preferred to list the python dependencies as arguments to the derivation.
