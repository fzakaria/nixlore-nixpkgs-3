From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Sun, 23 Dec 2018 22:20:14 +0000
Message-ID: <52580.rc243777476@nixpkgs.nixlore.dev>
In-Reply-To: <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.patch.2437ecacce6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r243777476
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    pyyaml
> +    requests
> +    six
> +    swagger-ui-bundle
> +  ]
> +  ++ lib.optional (pythonOlder "3.4") pathlib
> +  ++ lib.optional (pythonOlder "3.6") typing
> +  ++ lib.optional isPy3k aiohttp

Forgot to mention `lib.optionals` which takes a list. This would make this look simpler
```suggestion
  ++ lib.optionals isPy3k [ aiohttp aiohttp-jinja2 json ]
```

I tend to use `optional` when it's singular and `optionals` when there's multiple.
