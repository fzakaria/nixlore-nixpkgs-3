From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sat, 22 Dec 2018 18:01:38 +0000
Message-ID: <52580.rc243742758@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243742758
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

When these become long long this, it's almost better to just list them individually.

Like
```
propagatedBuildInputs = [
  aiohttp
  aiohttp-jinja2
  ujson
  gevent
  ...
];
```

If you do decide to do that, you should do similarly with `checkInputs`.
