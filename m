From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Sat, 26 Dec 2026 22:14:13 +0000
Message-ID: <432632.rc5063063711@nixpkgs.nixlore.dev>
In-Reply-To: <432632.patch.6fd9e86be4d4@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.patch.6fd9e86be4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r5063063711
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226221413.xs9WUp1Mn20kAf6WAnEpTE88QxeDgUw1tfjiO8jSaIo@z>

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -86,15 +101,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +          "--control_file",
> +          "{connection_file}"
> +        ],
> +        "display_name": "Rust",
> +        "language": "rust",
> +        "interrupt_mode": "message"
> +      }
> +      EOF

This is probably better done in a separate `pkgs/by-name/ev/evcxr/kernel.json` with `substitute --replace-fail`. Alternatively, consider running `JUPYTER_PATH="$out/share/jupyter/" "$out/bin/evcxr_jupyter" --install` — this requires `buildPlatform` to be able to run `hostPlatform` binaries, but reduces the need to duplicate the installation logic.
