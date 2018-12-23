From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sun, 23 Dec 2018 21:29:04 +0000
Message-ID: <52580.rc243776341@nixpkgs.nixlore.dev>
In-Reply-To: <52580.rc243742758@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.rc243742758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243776341
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "zalando";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1psbql502xa7g8q4m7mpqpdicyb2kffgq9wvrq9jr7ld22k2m282";
> +  };
> +
> +  checkInputs = [ pytest mock flake8 pytest-aiohttp ];
> +  propagatedBuildInputs = [ aiohttp aiohttp-jinja2 ujson gevent jsonschema clickclick

I've modified that part as you suggested. However there are a lot of unit tests failing if I'm trying to build it for Python 2.7 or Python 3.6. Should we disable the tests for that versions?
