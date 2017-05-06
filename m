From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytest-flake8: init at 0.8.1
Date: Sat, 06 May 2017 10:45:39 +0000
Message-ID: <25549.rc115118012@nixpkgs.nixlore.dev>
In-Reply-To: <25549.rc115115681@nixpkgs.nixlore.dev>
References: <25549@nixpkgs.nixlore.dev> <25549.rc115115681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25549#discussion_r115118012
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-flake8/default.nix b/pkgs/development/python-modules/pytest-flake8/default.nix
> @@ -0,0 +1,25 @@
> +{lib, buildPythonPackage, fetchPypi, pytest, flake8}:
> +
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "pytest-flake8";
> +  version = "0.8.1";
> +
> +  propagatedBuildInputs = [ pytest flake8 ];

That is never going to happen. Packages don't only have version-dependent dependencies but also things like patches, tests and non-Python dependencies which can change within the package set. There's no way we can maintain that, and especially not while Python packages are not declarative.

If you want to change version, how would Nix deal with that? Would it be dumb and just pick the version (override within the fixed-point) or should it try to resolve dependencies like `conda` does with a SAT-solver. That brings further issues with determinism where the eventual package set depends on the exact implementation and weights given to the SAT-solver. And, it would require the declarative requirements of all packages (although we could have those then in Nixpkgs).  They're looking at implementing a SAT-solver for `pip` but some now also start to realize that to actually make it useful they need to have the requirements of all (possible) dependencies. PyPI doesn't have that, the set would be huge, and would likely have to be kept locally.

Perhaps most important is actually why you would want to work with multiple versions in the first place? As user or developer you're interested in features and security fixes. Why should you bother explicitly with versions of each of your packages? Wouldn't it make far more sense if you would get a package set that provides packages that are absolutely known to work together, and as developer would only support your package within certain specific package sets. Thereby, reducing the huge amount of combinations that could exist.

I've brought this issue up on `distutils-sig` once, where I suggested creating curated package sets like Haskell LTS. With Haskell LTS you have periodic releases of the package sets along with maintenance releases. This seriously reduces the amount of maintenance for developers, packagers, and makes it easier for users as they're more likely to get a set of packages that actually works. This is also the reason why we can relatively easily support Haskell LTS in Nixpkgs.
