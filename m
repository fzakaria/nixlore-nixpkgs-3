From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 01:44:03 +0000
Message-ID: <53599.rc245855665@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245830600@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245830600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245855665
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clikit/default.nix b/pkgs/development/python-modules/clikit/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi,
> +  isPy27, isPy34,
> +  pylev, pastel, typing, enum34 }:
> +buildPythonPackage rec {
> +  pname = "clikit";
> +  version = "0.2.3";
> +
> +  src = fetchPypi {

Although for `pylev` getting the GitHub source worked so we could run tests because it uses `setup.py`, for `clikit` I'm running into a chicken-egg problem because it wants to use `poetry` as its build system to build from `pyproject.toml`. Thoughts?

My instinct is we bootstrap just by not using tests, and then somehow use that that `poetry` to rebuild its dependencies with tests, but I'm not sure how to do that.
