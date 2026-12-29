From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 10.9 -> 10.10
Date: Tue, 29 Dec 2026 23:15:45 +0000
Message-ID: <597062.rc5092234314@nixpkgs.nixlore.dev>
In-Reply-To: <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
References: <597062@nixpkgs.nixlore.dev> <597062.patch.0884539c7874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597062#discussion_r5092234314
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229231545.2laYOKCG1EOmy7u9XZz0FVp92sqA8sBQIzNdmwTYb7k@z>

> diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
> @@ -71,11 +65,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      url = "https://github.com/sagemath/sage/commit/854ea0e546ee24ff09072ee77550b944b54f697c.patch?full_index=1";
> -      revert = true;
> -      hash = "sha256-j5evAmOtKEG4OVFb/w/SVY2vvP5BSkqHBDmnroh8XY0=";
> -    })
> +    ./patches/remove-pyi-references.patch
> +
> +    # https://github.com/sagemath/sage/pull/43269
> +    ./patches/fix-docbuild-builder-test.patch

```suggestion
```

I looked into this a bit and the test failures seem to be caused by our `sage-src` missing a whole bunch of `__init__.py` files, which only get added during `meson setup`: https://github.com/sagemath/sage/blob/10.10/meson.build#L41-L215

It feels to me like we should be adding these `__init__.py` files so that our `sage-src` looks a bit more like upstream's `$SAGE_SRC`. The way this is done upstream doesn't make it exactly easy for us, but adding the following further down in `buildPhase` (say) seems to do the trick:
```sh
    # meson.build generates these __init__.py files in the source tree at
    # configure time
    initFiles=$(sed -n "s|^  '\(src/.*/__init__\.py\)',\$|\1|p" meson.build)
    if [ -z "$initFiles" ]; then
      echo "no __init__.py list found in meson.build" >&2; exit 1
    fi
    for f in $initFiles; do
      echo "# Here so that cython creates the correct module name" >"$f"
    done
```
