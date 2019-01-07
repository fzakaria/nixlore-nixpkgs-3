From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 23:21:27 +0000
Message-ID: <53599.rc245831965@nixpkgs.nixlore.dev>
In-Reply-To: <53599.patch.a9ced39e8833@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.patch.a9ced39e8833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245831965
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cachy/default.nix b/pkgs/development/python-modules/cachy/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, memcached
> +, msgpack-python
> +}:
> +buildPythonPackage rec {
> +  pname = "cachy";
> +  version = "0.2.0";
> +
> +  src = fetchPypi {

:rofl: No tests in here either, don't get why people aren't distributing these things.

I'm flipping the switch and saying that we should probably use `fetchFromGitHub` to get a source archive for all packages that don't have tests on pypi. Only exception would be when the tests look problematic.
