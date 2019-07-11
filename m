From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flask: init at 0.15.0
Date: Thu, 11 Jul 2019 12:58:26 +0000
Message-ID: <62665.rc302527811@nixpkgs.nixlore.dev>
In-Reply-To: <62665.patch.e2b348defe4b@nixpkgs.nixlore.dev>
References: <62665@nixpkgs.nixlore.dev> <62665.patch.e2b348defe4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62665#discussion_r302527811
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flask/default.nix b/pkgs/development/python-modules/pytest-flask/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildPythonPackage, fetchPypi, pytest, flask, werkzeug, setuptools_scm }:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-flask";
> +  version = "0.15.0";
> +
> +  src = fetchPypi {

Could you fetch from GitHub and enable tests https://github.com/pytest-dev/pytest-flask/tree/master/tests?

##### also add a  comment no tests in are in PyPI Tarball.
