From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django_extensions : init at 1.8.1
Date: Sat, 22 Jul 2017 09:39:03 +0000
Message-ID: <27378.rc128893719@nixpkgs.nixlore.dev>
In-Reply-To: <27378.rc128795597@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev> <27378.rc128795597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378#discussion_r128893719
X-GitHub-Login: wizzup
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

Thank a lot. I don't really understand build system (`buildInputs`, `propagatedBuildInputs`, `nativeBuildInputs`, etc). I try reading [manual](https://nixos.org/nixpkgs/manual/#handling-dependencies) but doesn't fully get them.

Never have any problem with current expression, so I assume I wrote it correctly.
