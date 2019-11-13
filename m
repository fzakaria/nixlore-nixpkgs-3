From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:06:09 +0000
Message-ID: <73074.rc346001227@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.4cb6a88b3811@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.4cb6a88b3811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346001227
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prance/default.nix b/pkgs/development/python-modules/prance/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pytest
> +    pytestcov
> +    openapi-spec-validator
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "tests_require = dev_require," "tests_require = None,"

shouldn't be necessary since you skip the checkPhase anyway
