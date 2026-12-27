From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: 0.5.32 -> 0.6.0
Date: Sun, 27 Dec 2026 11:10:59 +0000
Message-ID: <607973.rc5065937653@nixpkgs.nixlore.dev>
In-Reply-To: <607973.patch.2e32678b7b6a@nixpkgs.nixlore.dev>
References: <607973@nixpkgs.nixlore.dev> <607973.patch.2e32678b7b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607973#discussion_r5065937653
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227111059.jMs5BoIA6bvmFeLiQ4Qp3JHqWjSdvg2Pk__wFVw8i9c@z>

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

You can use writableTmpDirAsHomeHook in nativeCheckInputs instead
