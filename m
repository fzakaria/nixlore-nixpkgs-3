From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sccache: fix static build
Date: Sat, 19 Dec 2026 19:51:59 +0000
Message-ID: <603649.rc4989656741@nixpkgs.nixlore.dev>
In-Reply-To: <603649.rc4963159576@nixpkgs.nixlore.dev>
References: <603649@nixpkgs.nixlore.dev> <603649.rc4963159576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603649#discussion_r4989656741
X-GitHub-Login: doronbehar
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

What you wrote is not Nix comment as I asked - it is a GitHub comment.
