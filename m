From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 11:44:45 +0000
Message-ID: <605737.rc5016476691@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014620643@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014620643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5016476691
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222114445.5GHF-4jqEG5-rpq4QFZOVOCAkljt5H5e5yne2SPlLws@z>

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

This one is also really odd, we should definitely not run `go test` as part of the crate tests:

```
       > ---- indigo_client_reads_tickets_and_patches_in_the_org_tangled_shapes stdout ----
       >
       > thread 'indigo_client_reads_tickets_and_patches_in_the_org_tangled_shapes' (82875) panicked at knot2/crates/knot-xrpc/tests/atproto_interop.rs:32:37:
       > go test launches: Os { code: 2, kind: NotFound, message: "No such file or directory" }
       >
```

Maybe we should selectively enable crates for testing after all, not `knot-*`, at least until the upstream quality of tests improves.
