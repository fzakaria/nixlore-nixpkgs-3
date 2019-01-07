From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 23:24:17 +0000
Message-ID: <53599.rc245832504@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.33f486f456ab@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.33f486f456ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245832504
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tomlkit/default.nix b/pkgs/development/python-modules/tomlkit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, codecov
> +, black
> +}:
> +buildPythonPackage rec {
> +  pname = "tomlkit";
> +  version = "0.5.3";
> +
> +  src = fetchPypi {

Tests weren't distributed on pypi, also take note when using `fetchFromGitHub` that this repo has a submodule https://github.com/sdispater/tomlkit/tree/master/tests

So you'll need to add `fetchSubmodules = true;`.
