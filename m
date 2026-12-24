From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium-bin: init at 0.23.4.1
Date: Thu, 24 Dec 2026 04:12:35 +0000
Message-ID: <605069.rc5041849307@nixpkgs.nixlore.dev>
In-Reply-To: <605069.patch.a7239774287f@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev> <605069.patch.a7239774287f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#discussion_r5041849307
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224041235.wHLbJk_t_5iqFTgMwrxfvepJhMs-UN-7pODjnMMbSZc@z>

> diff --git a/pkgs/by-name/he/helium-bin/package.nix b/pkgs/by-name/he/helium-bin/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  src =
> +    sources.${stdenv.hostPlatform.system}
> +      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    wrapGAppsHook3
> +  ];

`wrapGAppsHook3` uses `makeBinaryWrapper` by default, which does not run a shell, so `--add-flags "\''${NIXOS_OZONE_WL:+...}"` on line 107 gets passed literally to Chromium instead of expanding at runtime.

To make env expansion work (and preserve splicing with `strictDeps = true`), override it with `makeShellWrapper` from `buildPackages`, same as `brave`:
```nix
(buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
```
Also worth adding `--enable-wayland-ime=true` to the Wayland flags (matching `chromium`, `google-chrome`, and `brave`) so Wayland input methods like `fcitx5` work.
