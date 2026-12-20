From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dprint-plugins: update plugins and build from source
Date: Sun, 20 Dec 2026 13:45:43 +0000
Message-ID: <604954.rc4993233431@nixpkgs.nixlore.dev>
In-Reply-To: <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
References: <604954@nixpkgs.nixlore.dev> <604954.patch.745a9e35db78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604954#discussion_r4993233431
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134543.ylYonf25gnrq8EGguxBB3L49M6zLE75GUisKk4nQdmI@z>

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -18,58 +43,118 @@ let
> [...]
> +        installPhase = ''
> +          runHook preInstall
> +          mkdir -p $out
> +          cp target/wasm32-unknown-unknown/release/*.wasm $out/plugin.wasm
> +          runHook postInstall
> +        '';
> +
> +        nativeBuildInputs = [ lld ];

Top-level `lld` is currently `21.1.8`, while `rustc` uses LLVM `23.1.6`. Using `rustPlatform`'s matching `lld` avoids pulling in a second LLVM/LLD version (and lets you drop `lld,` from the top-level args on line 10).

```suggestion
        nativeBuildInputs = [ rustPlatform.rust.rustc.llvmPackages.lld ];
```
