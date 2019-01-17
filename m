From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] djangorestframework-jwt: init at 1.11.0
Date: Thu, 17 Jan 2019 23:10:41 +0000
Message-ID: <53698.rc248876198@nixpkgs.nixlore.dev>
In-Reply-To: <53698.rc248861023@nixpkgs.nixlore.dev>
References: <53698@nixpkgs.nixlore.dev> <53698.rc248861023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53698#discussion_r248876198
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djangorestframework-jwt/default.nix b/pkgs/development/python-modules/djangorestframework-jwt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "django-rest-framework-jwt";
> +    rev = "${version}";
> +    sha256 = "1ddi1vx3yvxzsjmxx37sxnbaq27gzzwymaicqcwp9plpdzgdz79s";
> +  };
> +
> +  propagatedBuildInputs = [ pyjwt django djangorestframework ];
> +
> +  doCheck = false;

Yes, please use the PyPI tarball and add a comment explaining why the tests can't be run.
