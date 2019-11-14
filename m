From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Thu, 14 Nov 2019 15:25:20 +0000
Message-ID: <73074.rc346377338@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc346000207@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc346000207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346377338
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-openid/default.nix b/pkgs/development/python-modules/flask-openid/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    flask
> +  ] ++ (if isPy27 then [ python-openid ] else [ python3-openid ]);
> +
> +  # no tests for repo...
> +  doCheck = false;

I checked on github and it seems there really are no tests: https://github.com/mitsuhiko/flask-openid/commit/83534279b9f10e615612b837738d2817b01bcf1a
