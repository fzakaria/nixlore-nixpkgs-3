From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 13:44:54 +0000
Message-ID: <604954.rc4993230134@nixpkgs.nixlore.dev>
In-Reply-To: <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993230134
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134454.SiFu-I5VbUoqW1Jtt5PvVMsA90V0Rq8V86cdUTySUpw@z>

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -18,58 +43,118 @@ let
> [...]
> +          dprint expects a plugin path to end with .wasm extension
> +
> +          for auto update with nixpkgs-update to work
> +          we cannot have .wasm extension at the end in the nix store path
> +        */
> +        buildPhase = ''
> +          runHook preBuild
> +          cargo build --release --target wasm32-unknown-unknown ${lib.escapeShellArgs cargoBuildFlags}

Overriding `buildPhase` bypasses `cargoBuildHook`, which normally passes `-j "$NIX_BUILD_CORES"` and `--offline`.

```suggestion
          cargo build --release --offline -j "$NIX_BUILD_CORES" --target wasm32-unknown-unknown ${lib.escapeShellArgs cargoBuildFlags}
```
