From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Sun, 13 Dec 2026 21:49:43 +0000
Message-ID: <600199.rc4906413329@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.3c8843d6c0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4906413329
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213214943.jZ_37FKk2cssTFRSpXSOdez0S3zrufKOK66Hk2p-_5k@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    mkdir -p "$TMPDIR/dedalus-tests" && cd "$TMPDIR/dedalus-tests"
> +    python -m dedalus test
> +    runHook postCheck
> +  '';

It'd be really great if we could use `pytestCheckHook` here instead, as that would allow us e.g. to easily disable individual tests if they fail using `disabledTests`, pass flags to pytest via `pytestFlags`, etc.

This could then also allow us to remove the `pytest-benchmark` and `pytest-cov` dependencies. (We're generally not interested in benchmarking nor measuring coverage.)
