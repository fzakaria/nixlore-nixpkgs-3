From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Wed, 14 Mar 2018 17:04:58 +0000
Message-ID: <36806.rc174535941@nixpkgs.nixlore.dev>
In-Reply-To: <36806.patch.5fdfe61b3594@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev> <36806.patch.5fdfe61b3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#discussion_r174535941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distro/11.nix b/pkgs/development/python-modules/distro/11.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchPypi, buildPythonPackage, pytest, pytestcov, tox }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

`name` should not be added to python packages anymore.
