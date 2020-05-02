From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: fix to find OpenGL libraries
Date: Sat, 02 May 2020 14:44:39 +0000
Message-ID: <86475.rc418966851@nixpkgs.nixlore.dev>
In-Reply-To: <86475.patch.dcba727d0d15@nixpkgs.nixlore.dev>
References: <86475@nixpkgs.nixlore.dev> <86475.patch.dcba727d0d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86475#discussion_r418966851
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -15,7 +15,42 @@ stdenv.mkDerivation rec {
> [...]
> +    # Apitrace wraps programs using LD_PRELOAD wrappers (in $out/lib/apitrace/wrappers).
> +    # Theses wrappers replace the library loader used by the original program
> +    # by overriding `dlopen`.
> +    #
> +    # In order to find the correct OpenGL library, apitrace wrappers should
> +    # have the correct rpath. This is done in the following lines.
> +    # To stay simple, we add paths for 32 and 64 bits unconditionally. This
> +    # have no impact on the final closure size.

```suggestion

    # Since https://github.com/NixOS/nixpkgs/pull/60985, we add `/run-opengl-driver[-32]`
    # to the `RUNPATH` of dispatcher libraries `dlopen()` ing OpenGL drivers.
    # `RUNPATH` doesn't propagate throughout the whole application, but only
    # from the module performing the `dlopen()`.
    # 
    # Apitrace wraps programs by running them with `LD_PRELOAD` pointing to `.so`
    # files in $out/lib/apitrace/wrappers.
    # 
    # Theses wrappers effectively wrap the `dlopen()` calls from `libglvnd`
    # and other dispatcher libraries, and run `dlopen()`  by themselves.
    # 
    # As `RUNPATH` doesn't propagate through the whole library, and they're now the
    # library doing the real `dlopen()`, they also need to have
    # `/run-opengl-driver[-32]` added to their `RUNPATH`.
    #
    # To stay simple, we add paths for 32 and 64 bits unconditionally.
    # This doesn't have an impact on closure size, and if the 32 bit drivers
    # are not available, that folder is ignored.
```
