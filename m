From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] djangorestframework-jwt: init at 1.11.0
Date: Fri, 18 Jan 2019 09:46:15 +0000
Message-ID: <53698.rc248980715@nixpkgs.nixlore.dev>
In-Reply-To: <53698.patch.9cc1be5e77c9@nixpkgs.nixlore.dev>
References: <53698@nixpkgs.nixlore.dev> <53698.patch.9cc1be5e77c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53698#discussion_r248980715
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-jwt/default.nix b/pkgs/development/python-modules/djangorestframework-jwt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pyjwt django djangorestframework ];
> +
> +  # 1. ./runtests.py fails because the project must be tested against a django
> +  # installation, there are missing database tables for User, that don't exist.
> +  # 2. running `tox` is broken as well.
> +  # 3. https://github.com/GetBlimp/django-rest-framework-jwt/issues/212

The first point is enough.
