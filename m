From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: run all tests including those requiring git-lfs
Date: Sun, 20 Dec 2026 11:40:02 +0000
Message-ID: <560711.rc4992761815@nixpkgs.nixlore.dev>
In-Reply-To: <560711.patch.b4dd3c78fde4@nixpkgs.nixlore.dev>
References: <560711@nixpkgs.nixlore.dev> <560711.patch.b4dd3c78fde4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560711#discussion_r4992761815
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220114002.jAd5JjODVyVwnRMqzUL-1KJWVY24c0ap__dRDi__d60@z>

> diff --git a/pkgs/by-name/mc/mcap-cli/package.nix b/pkgs/by-name/mc/mcap-cli/package.nix
> @@ -70,12 +70,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +        "testdata/db3"
> +        "tests/conformance/data"
> +      ];
> +      fetchLFS = true;
> +      hash = "sha256-lhErIL0hW/XFo8WWTtAc0LewtFFDzX8QvdKksngk2Ow=";
> +    };
> +    tests.full = finalAttrs.finalPackage.overrideAttrs (old: {
> +      checkFlags = [ ];

Why do you need here an empty list?
