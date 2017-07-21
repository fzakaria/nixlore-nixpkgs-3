From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django_extensions : init at 1.8.1
Date: Fri, 21 Jul 2017 15:46:30 +0000
Message-ID: <27378.rc128795597@nixpkgs.nixlore.dev>
In-Reply-To: <27378.patch.d903b4fb2323@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev> <27378.patch.d903b4fb2323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378#discussion_r128795597
X-GitHub-Login: lsix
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

According to https://github.com/django-extensions/django-extensions/blob/b66dad0b4a3525a0f95977d198df87230907a154/setup.py#L130W `six` should probably be places in the `propagatedBuildInputs`.
