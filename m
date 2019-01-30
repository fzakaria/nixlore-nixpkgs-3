From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Wed, 30 Jan 2019 12:44:07 +0000
Message-ID: <52580.rc252239960@nixpkgs.nixlore.dev>
In-Reply-To: <52580.rc243777476@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev> <52580.rc243777476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#discussion_r252239960
X-GitHub-Login: elohmeier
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

Thanks for that tip! I've changed it to "optionals".
