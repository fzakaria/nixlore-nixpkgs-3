From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/javascript: move buildNpmPackage and fetchNpmDeps to reference
Date: Mon, 28 Dec 2026 22:03:51 +0000
Message-ID: <608571.rc5079356297@nixpkgs.nixlore.dev>
In-Reply-To: <608571.patch.1bd358b8cacf@nixpkgs.nixlore.dev>
References: <608571@nixpkgs.nixlore.dev> <608571.patch.1bd358b8cacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608571#discussion_r5079356297
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/fetch-npm-deps.section.md b/doc/functions/fetch-npm-deps.section.md
> @@ -0,0 +1,82 @@
> [...]
> +  ];
> +
> +  # Dummy phase to produce an output here
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir $out
> +    ln -s "$npmDeps" "$out/npmDeps"

I just realized that this is useless. Perhaps this should do *something* with node_modules?
