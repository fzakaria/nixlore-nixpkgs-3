From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Mon, 29 Jan 2018 02:00:37 +0000
Message-ID: <34361.rc164323793@nixpkgs.nixlore.dev>
In-Reply-To: <34361@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r164323793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doitlive/default.nix b/pkgs/development/python-modules/doitlive/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "19i16ca835rb3gal1sxyvpyilj9a80n6nikf0smlzmxck38x86fj";
> +  };
> +
> +  propagatedBuildInputs = [ click ];
> +
> +  checkInputs = [ ipython ];

Did you try specifying a custom `checkPhase` such that the tests are run? This should be something like `invoke test` oder `py.test`.
