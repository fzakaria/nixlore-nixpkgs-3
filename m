From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flask: init at 0.15.0
Date: Fri, 12 Jul 2019 08:21:24 +0000
Message-ID: <62665.rc302876229@nixpkgs.nixlore.dev>
In-Reply-To: <62665.rc302527811@nixpkgs.nixlore.dev>
References: <62665@nixpkgs.nixlore.dev> <62665.rc302527811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62665#discussion_r302876229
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

yeah it wants a file at `pytest_flask/_version.py` with `version = '${version}'` in it.
But I feel a hack like that wouldn't be a good idea so we can leave it as is.
