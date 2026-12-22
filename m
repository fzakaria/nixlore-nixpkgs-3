From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 09:37:20 +0000
Message-ID: <605737.rc5014844014@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014620643@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014620643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014844014
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;
> +
> +  nativeCheckInputs = [
> +    cacert
> +    gitMinimal
> +    writableTmpDirAsHomeHook
> +  ];

Note that I still get this error right now, even after adding git-lfs-transfer:

```
failures:

---- the_lfs_stack_is_conformant_with_the_reference_server_and_client stdout ----

thread 'the_lfs_stack_is_conformant_with_the_reference_server_and_client' (35578) panicked at knot2/crates/knot-sim/tests/lfs_roundtrip.rs:101:23:
the lfs conformance gate found no scutiger git-lfs-transfer on PATH. Install it or set KNOT_LFS_CONFORMANCE=skip to skip the gate.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
