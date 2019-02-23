From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Sat, 23 Feb 2019 21:34:35 +0000
Message-ID: <56199.rc259594003@nixpkgs.nixlore.dev>
In-Reply-To: <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r259594003
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -41,11 +40,11 @@ let
>      optionals (elem "drm" eglPlatforms)
>      (if (stdenv.isAarch32 || stdenv.isAarch64)
>      then ["nouveau"]
> -    else ["i915" "i965" "nouveau" "radeon" "r200"]);

X.org couldn't start so the dri `i915` driver should be kept by default instead of the gallium `i915`.

Actually doesn't seem to be a dri/gallium thing (`$drivers` twice?).
```
[    59.880] (EE) AIGLX error: dlopen of /nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers//nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers/lib/dri/i965_dri.so failed (/nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers//nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers/lib/dri/i965_dri.so: cannot open shared object file: No such file or directory)
[    59.880] (EE) AIGLX error: unable to load driver i965
[    59.880] (EE) AIGLX error: dlopen of /nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers//nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers/lib/dri/swrast_dri.so failed (/nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers//nix/store/0323ar9rjgk39269v6w62h5vwpx9nlw7-mesa-noglu-19.1.0-devel-drivers/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory)
[    59.880] (EE) AIGLX error: unable to load driver swrast
[    59.880] (EE) GLX: could not load software renderer
```

This isn't an error with `mesa`, or so I believe but rather the `*.pc` files have changed at `19.1.0-devel`.

Nope just me adding options without fully knowing how they effect the output.
