From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Sun, 20 Dec 2026 11:41:51 +0000
Message-ID: <560711.rc4992768295@nixpkgs.nixlore.dev>
In-Reply-To: <560711.patch.2de14bdd91be@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.patch.2de14bdd91be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4992768295
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220114151.EjB38cMkSKjbQGNbXGJLYBPC6YLKoT3yQNKGT4JnxwU@z>

> diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
> @@ -70,12 +70,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      checkFlags = [ ];
> +      # Replace the Git LFS pointer files with the real fixtures. preCheck runs at the
> +      # source root, before cargoCheckHook enters buildAndTestSubdir, so the copy lands
> +      # at the repo-relative paths the tests read.
> +      preCheck = ''
> +        cp -rf --no-preserve=mode ${finalAttrs.passthru.testFixtures}/. .
> +      '';
> +    });

Why don't you just set another `sourceRoot` for this passthru test?
