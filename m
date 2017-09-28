From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guile-sdl2: 0.1.0 -> 0.2.0
Date: Thu, 28 Sep 2017 09:39:50 +0000
Message-ID: <29887.rc141571745@nixpkgs.nixlore.dev>
In-Reply-To: <29887.rc141570663@nixpkgs.nixlore.dev>
References: <29887@nixpkgs.nixlore.dev> <29887.rc141570663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29887#discussion_r141571745
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-sdl2/default.nix b/pkgs/development/guile-modules/guile-sdl2/default.nix
> @@ -1,46 +1,38 @@
> [...]
> +  configureFlags = [
> +    "--with-libsdl2-prefix=${SDL2}"
> +    "--with-libsdl2-image-prefix=${SDL2_image}"
> +    "--with-libsdl2-ttf-prefix=${SDL2_ttf}"
> +    "--with-libsdl2-mixer-prefix=${SDL2_mixer}"
> +  ];
> +
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

It just gets rid of compilation warnings/errors such as (WARNING, ERROR, etc):

```
;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
;;;       or pass the --no-auto-compile argument to disable.
;;; compiling /nix/store/1djqc42mqb1hacj40228cm2wq50i8c1d-guile-2.2.0/bin/guild
;;; WARNING: compilation of /nix/store/1djqc42mqb1hacj40228cm2wq50i8c1d-guile-2.2.0/bin/guild failed:
;;; ERROR: failed to create path for auto-compiled file "/nix/store/1djqc42mqb1hacj40228cm2wq50i8c1d-guile-2.2.0/bin/guild"
  GEN      sdl2/config.go
wrote `sdl2/config.go'
;;; note: auto-compilation is enabled, set GUILE_AUTO_COMPILE=0
;;;       or pass the --no-auto-compile argument to disable.
;;; compiling /nix/store/1djqc42mqb1hacj40228cm2wq50i8c1d-guile-2.2.0/bin/guild
;;; WARNING: compilation of /nix/store/1djqc42mqb1hacj40228cm2wq50i8c1d-guile-2.2.0/bin/guild failed:
;;; ERROR: failed to create path for auto-compiled file "/nix/store/1djqc42mqb1hacj40228cm2wq50i8c1d-guile-2.2.0/bin/guild"
```

I can still remove it though if you'd like?
