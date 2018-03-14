From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Wed, 14 Mar 2018 17:04:50 +0000
Message-ID: <36806.rc174535905@nixpkgs.nixlore.dev>
In-Reply-To: <36806.patch.5fdfe61b3594@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev> <36806.patch.5fdfe61b3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#discussion_r174535905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/node-semver/2.nix b/pkgs/development/python-modules/node-semver/2.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchPypi, buildPythonPackage, pytest, tox }:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";

`name` should not be added to python packages anymore.
