From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccache: fix static build
Date: Fri, 18 Dec 2026 14:03:52 +0000
Message-ID: <603649.rc4978420011@nixpkgs.nixlore.dev>
In-Reply-To: <603649.rc4963159576@nixpkgs.nixlore.dev>
References: <603649@nixpkgs.nixlore.dev> <603649.rc4963159576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603649#discussion_r4978420011
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
> @@ -71,6 +72,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isStatic [
> +    # ldd failed on a non-ET_EXEC elf
> +    "--skip=compiler::rust::test_toolchain_package_through_symlinked_libdir"
> +  ];
> +
> +  cargoTestFlags = [
> +    "--no-fail-fast"

Strictly speaking this isn't needed, but the build takes quite long, so I would like to see *all* test failures rather than just the first.
