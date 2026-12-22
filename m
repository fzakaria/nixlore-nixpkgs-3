From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: 1.7.27 -> 2.0.0
Date: Tue, 22 Dec 2026 14:53:02 +0000
Message-ID: <605720.rc5019049390@nixpkgs.nixlore.dev>
In-Reply-To: <605720.patch.908bafac5587@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev> <605720.patch.908bafac5587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720#discussion_r5019049390
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222145302.NVYS__DyldpFUwFvNwILNFP0BX8MnplesvQt4cT0AVs@z>

> diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
> @@ -72,6 +76,22 @@ let
> [...]
> +            --replace-fail "wasm-pack " ${lib.escapeShellArg "${wasm-pack}/bin/wasm-pack "}
> +
> +          # The cast bindings disable reference-types and rebuild std with nightly
> +          # `-Z build-std` to support Chromecast browsers. Within the desktop app
> +          # they only run in Electron, so build them with the stable toolchain.
> +          substituteInPlace packages/wasm/cast/package.json \
> +            --replace-fail " -- -Z build-std=panic_abort,std" ""
> +          rm ../rust/bindings/wasm/cast/.cargo/config.toml

This isn't needed for ente-desktop, as when building ente-web for photos it only builds prelogin and photos bindings, not cast bindings which needs the nightly toolchain.

```suggestion
```
