From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sat, 22 Dec 2018 18:29:32 +0000
Message-ID: <52580.rc243743225@nixpkgs.nixlore.dev>
In-Reply-To: <52580.rc243742758@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.rc243742758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243743225
X-GitHub-Login: worldofpeace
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

I'm seeing that we're probably missing `six pathlib typing` with the latter two needing certain interpreter versions.

There also seems to a bit of that for the optional dependencies you've added, in particular for testing https://github.com/zalando/connexion/blob/1afdc77219abf244ca6bbb70f04ab8f2e6193ffd/setup.py#L53

You can constrain `pathlib` like this for example:
```
propagatedBuildInputs = [ 
  ...
] ++ lib.optional (pythonOlder "3.4") pathlib;
```

###### `optional` is documented [here](https://github.com/NixOS/nixpkgs/blob/5747c7114ee6dad9701c75fe828c4629ca1d1643/lib/lists.nix#L243)
