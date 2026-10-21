From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.crytic-compile: enable __structuredAttrs, use finalAttrs
Date: Wed, 21 Oct 2026 00:20:55 +0000
Message-ID: <531784.rc4331728534@nixpkgs.nixlore.dev>
In-Reply-To: <531784.patch.db132ebf6478@nixpkgs.nixlore.dev>
References: <531784@nixpkgs.nixlore.dev> <531784.patch.db132ebf6478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531784#discussion_r4331728534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021002055.EOB_P6impJtcGxlbRQBpfLaccMg3xJvvAsFpnFt-Iv0@z>

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -60,6 +77,111 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "test_virtual_override_references_and_implementations"
> +    "test_with_explicit_return[False]"
> +    "test_with_explicit_return[True]"
> +    "test_yul_parser_assembly_slot"
> +    "test_yul_parser_sstore_sload"
> +
> +    # Require ganache which isn't in nixpkgs
> +    "test_read_storage[StorageLayout-storage_layout]"

We generally do not ignore variants to keep the lists shorter.
