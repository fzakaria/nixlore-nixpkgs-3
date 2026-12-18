From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.5
Date: Fri, 18 Dec 2026 15:31:49 +0000
Message-ID: <603606.rc4979497757@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.a884df4ed019@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.a884df4ed019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4979497757
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218153149.Q4CIUVl84hL5nuIg7h4g5waVfKvnXbH4oOod5q0NszM@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,360 @@
> [...]
> +    done
> +  '';
> +
> +  preBuild = ''
> +    # vendored git workspace crates are flattened to <name>-<version>, so rune-paint/build.rs
> +    # cannot resolve ../rune-render/src/shaders. Stage the WGSL files inside rune-paint's
> +    # built-in shaders/ fallback (matching Rune's published .crate layout).
> +    vendor_dir="$NIX_BUILD_TOP/$(basename "$cargoDeps")"

the cargo dependencies are copied to `$(stripHash "$cargoDeps")`. See

https://github.com/NixOS/nixpkgs/blob/d01072898fae3fb63f98cad35d79288cd9273938/pkgs/build-support/rust/hooks/cargo-setup-hook.sh#L17

```suggestion
    vendor_dir="$NIX_BUILD_TOP/$(stripHash "$cargoDeps")"
```
