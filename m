From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django_extensions : init at 1.8.1
Date: Tue, 18 Jul 2017 09:40:51 +0000
Message-ID: <27378.rc127928301@nixpkgs.nixlore.dev>
In-Reply-To: <27378.rc127695662@nixpkgs.nixlore.dev>
References: <27378@nixpkgs.nixlore.dev> <27378.rc127695662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27378#discussion_r127928301
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-extensions/default.nix b/pkgs/development/python-modules/django-extensions/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "${pname}";
> +    repo = "${pname}";
> +    rev = "${version}";
> +    sha256 = "08rd9zswvjb9dixzyd3p3l3hw3wwhqkgyjvid65niybzjl1xdb5h";
> +  };
> +
> +  doCheck = false;

The test was failed at the time I create this PR, due to many dependencies are missing.

I fix this in next commit. Now pass all the tests.
