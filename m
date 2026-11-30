From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Mon, 30 Nov 2026 11:49:33 +0000
Message-ID: <582923.rc4738730766@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc4720116723@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc4720116723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4738730766
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130114933.jPyzmqplRCApMJU1S5Ib3HJ2GnyNTWziROWneOjOYaw@z>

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

You're right about uv and playwright. The framework suite runs now with the codegen tool on `PYTHONPATH`: 9613 passed, 5 skipped. What's still excluded is repo tooling only — the tests that shell out to `uv`, `gh` and `pyright`, or need the npm-built SPA, Docker or mkdocs.
