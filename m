From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django_extensions : init at 1.8.1
Date: Sun, 23 Jul 2017 13:36:20 +0000
Message-ID: <27378.rc128919707@nixpkgs.nixlore.dev>
In-Reply-To: <27378.rc128795597@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev> <27378.rc128795597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378#discussion_r128919707
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "${pname}";
> +    repo = "${pname}";
> +    rev = "${version}";
> +    sha256 = "08rd9zswvjb9dixzyd3p3l3hw3wwhqkgyjvid65niybzjl1xdb5h";
> +  };
> +
> +  buildInputs = [ django vobject mock tox pytestcov pytest-django pytest shortuuid];

For python they have the following semantics:
- `propagatedBuildInputs`: all python packages, which should be available for consumers of this package or in other words runtime dependencies
- `buildInputs`: dependencies only needed to build the package, for python this is most often test dependencies like `mock` and `pytest`.
- `nativeBuildInputs`: if this package would be cross-compiled, host-native packages like compilers would be included here, however it is not that common for python packages to require them.
