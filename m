From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: 0.5.32 -> 0.6.0
Date: Mon, 28 Dec 2026 09:18:48 +0000
Message-ID: <607973.rc5072240817@nixpkgs.nixlore.dev>
In-Reply-To: <607973.rc5065937653@nixpkgs.nixlore.dev>
References: <607973@nixpkgs.nixlore.dev> <607973.rc5065937653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607973#discussion_r5072240817
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
> @@ -103,14 +103,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    # sandbox, so the tests kill the build. Workaround until
> -    # https://github.com/raphamorim/rio/pull/1812 is merged.
> -    "--skip=context::test::"
> -    "--skip=context::title::test::test_update_title"
> -  ];
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

Done, thanks.
