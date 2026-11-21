From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:24:10 +0000
Message-ID: <587941.rc4652215881@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652215881
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112410.5VL-GlyzFiUw-0IIy9cW77HcBQyERD-wB9bC_mpQTQo@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  qt6,
> +  ffmpeg,
> +  fontconfig,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Prefer `buildNpmPackage` (with `dontNpmBuild = true;` and `dontNpmInstall = true;` so CMake/Ninja still drives the build) instead of wiring `fetchNpmDeps` + `npmHooks.npmConfigHook` manually. It handles `npmDepsHash`, `strictDeps`, and `nodejs` setup automatically. Also no need to pin `nodejs_26`; default `nodejs` / `nodejs-slim` works fine here. See [the `buildNpmPackage` docs](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage).

```nix
buildNpmPackage (finalAttrs: {
  ...
  npmDepsHash = "sha256-FhQS3SNK31NFf4UuVMXcaEbt6ZL4K/S9fi3/khPENJI=";
  dontNpmBuild = true;
  dontNpmInstall = true;
  dontStrip = false;
```
