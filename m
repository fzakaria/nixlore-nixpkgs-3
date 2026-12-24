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

`wrapGAppsHook3` uses `makeBinaryWrapper` by default ([`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/top-level/all-packages.nix#L884-L895)), which does not run a shell — so `--add-flags "\''${NIXOS_OZONE_WL:+...}"` on line 107 gets passed literally to Chromium instead of expanding at runtime.

To make env expansion work (and preserve splicing with `strictDeps = true`), override it with `makeShellWrapper` from `buildPackages`, same as [`brave/make-brave.nix`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/applications/networking/browsers/brave/make-brave.nix#L221-L223):
```nix
(buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
```
Also worth adding `--enable-wayland-ime=true` to the Wayland flags (matching [`chromium`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/applications/networking/browsers/chromium/default.nix#L141-L143), [`google-chrome`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/by-name/go/google-chrome/package.nix#L286), and [`brave`](https://github.com/NixOS/nixpkgs/blob/1e69be93f90631933f1b6cb823bc985c152d2575/pkgs/applications/networking/browsers/brave/make-brave.nix#L327)) so Wayland input methods like `fcitx5` work.
