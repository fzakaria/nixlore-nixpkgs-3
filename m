From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 21:29:22 +0000
Message-ID: <53422.rc245489176@nixpkgs.nixlore.dev>
In-Reply-To: <53422.rc245484490@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev> <53422.rc245484490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245489176
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0jnp4xxaif585l76nqf3fviva4iclgdd51sksl342g880qzq0zwa";
> +  };
> +
> +  propagatedBuildInputs = [ snappy cffi ];
> +
> +  checkPhase = ''
> +    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
> +    HOME=$(mktemp -d) ${python.interpreter} setup.py test

Done.
