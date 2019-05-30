From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyworld: init at 0.2.8
Date: Thu, 30 May 2019 09:08:04 +0000
Message-ID: <62231.rc288914888@nixpkgs.nixlore.dev>
In-Reply-To: <62231.patch.38ef9c6ac888@nixpkgs.nixlore.dev>
References: <62231@nixpkgs.nixlore.dev> <62231.patch.38ef9c6ac888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62231#discussion_r288914888
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyworld/default.nix b/pkgs/development/python-modules/pyworld/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, numpy, cython
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyworld";
> +  version = "0.2.8";
> +
> +  src = fetchPypi {

The PyPI tarball does't contain any tests, hence `0 tests` will be logged in the build output. If there are any tests in the Git tarball (e.g. from GitHub), it's fine to use that one to have some tests running during the build. If there aren't any tests (or mostly impure ones that will break during `nix-build`), please set `doCheck = false`.
