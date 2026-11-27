From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Fri, 27 Nov 2026 13:43:59 +0000
Message-ID: <582923.rc4720116723@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.b51f20052650@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.b51f20052650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4720116723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127134359.zoAwRaXngPPcFJF1OTWCWq2NwqIyW2qxpZW5w4MNobM@z>

> diff --git a/pkgs/development/python-modules/hassette/default.nix b/pkgs/development/python-modules/hassette/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    watchfiles
> +    whenever
> +  ]
> +  ++ uvicorn.optional-dependencies.standard;
> +
> +  # The suite needs uv, pyright, playwright and the repository's own codegen
> +  # package to run, so it is not run here.
> +  doCheck = false;

uv to install more packages is a no for us, playwright sounds like a linter, but codegen we should be able to execute, right?
