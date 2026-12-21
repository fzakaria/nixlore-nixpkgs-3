From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Mon, 21 Dec 2026 07:21:31 +0000
Message-ID: <560711.rc4998089445@nixpkgs.nixlore.dev>
In-Reply-To: <560711.rc4992768295@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.rc4992768295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4998089445
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221072131.4vZFGkq2iZBl09aeW39Hu0BIWLzkaqVsCQa-F6bko1I@z>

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

Because tests need both the tests themselves and the files in the same place.
