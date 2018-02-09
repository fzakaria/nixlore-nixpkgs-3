From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 14:40:57 +0000
Message-ID: <34761.rc167244146@nixpkgs.nixlore.dev>
In-Reply-To: <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev> <34761.patch.1e5216751e66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#discussion_r167244146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +, parse
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyparser";
> +  version = "1.0";
> +
> +  src = fetchFromBitbucket {

Why not `fetchPypi`? `fetchPypi` is generally preferred because this makes it easier to override the `src`. However, in case e.g. tests are not uploaded to PyPI, it is better to use other sources.
The same applies for all other packages.
