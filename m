From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 22:37:57 +0000
Message-ID: <54425.rc249595330@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.eaa81a4cced8@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.eaa81a4cced8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249595330
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    six
> +    sqlalchemy
> +  ];
> +
> +  # TypeError: sort_query() missing 1 required positional argument: 'query'
> +  doCheck = !isPy3k;

If I build `python2.pkgs.sqlalchemy-utils`, I get `Ran 0 tests in 0.000s`. A custom `checkPhase` might be needed, probably `py.test sqlalchemy_utils tests`
