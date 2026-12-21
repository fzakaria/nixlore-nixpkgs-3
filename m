From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binance: init at 2.6.1
Date: Mon, 21 Dec 2026 12:39:43 +0000
Message-ID: <604289.rc5001214757@nixpkgs.nixlore.dev>
In-Reply-To: <604289.patch.958a62fd856c@nixpkgs.nixlore.dev>
References: <604289@nixpkgs.nixlore.dev> <604289.patch.958a62fd856c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604289#discussion_r5001214757
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221123943.Qq0ESQv-47C2Juc9QYK-_S8fI1fnYc9whoHoiYe4E7w@z>

> diff --git a/pkgs/by-name/bi/binance/package.nix b/pkgs/by-name/bi/binance/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    libxtst
> +    nss
> +  ];
> +
> +  runtimeDependencies = [
> +    libglvnd
> +    libnotify
> +  ];

```suggestion
  runtimeDependencies = [
    libnotify
  ];

  # autoPatchelfHook only adds runtimeDependencies to dynamic executables,
  # not to shared libraries. libGLESv2.so has no RUNPATH and dlopens
  # libGL.so.1/libEGL.so.1 from libglvnd, so add libglvnd via appendRunpaths.
  appendRunpaths = lib.makeLibraryPath [
    libglvnd
  ];
```

`runtimeDependencies` is only applied by `autoPatchelfHook` to dynamic executables (ELF files with an interpreter), not to shared libraries. This matters here because the bundled `libGLESv2.so` has no RUNPATH and `dlopen`s `libGL.so.1`/`libEGL.so.1` at runtime; a RUNPATH on the main `binance` executable is not searched when `dlopen` is issued from a shared object. As a result, `libglvnd` may not be found and hardware acceleration/WebGL can silently fall back. `appendRunpaths` is applied to every ELF file (see `pkgs/by-name/ci/cider-2/package.nix` for the same pattern), so could we use it for `libglvnd`?

`libnotify` can stay in `runtimeDependencies` since it is `dlopen`ed from the main executable, or also move to `appendRunpaths` if you prefer consistency.
