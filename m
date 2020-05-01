From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: fix to find OpenGL libraries
Date: Fri, 01 May 2020 20:34:15 +0000
Message-ID: <86475.rc418725957@nixpkgs.nixlore.dev>
In-Reply-To: <86475.patch.dcba727d0d15@nixpkgs.nixlore.dev>
References: <86475@nixpkgs.nixlore.dev> <86475.patch.dcba727d0d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86475#discussion_r418725957
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -15,7 +15,31 @@ stdenv.mkDerivation rec {
> [...]
> +      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib:/run/opengl-driver-32/lib"
> +
> +    # {e}glretrace dynamically open the OpenGL driver at runtime, so they need
> +    # a reference to libglvnd and libGL.
> +    wrapProgram $out/bin/eglretrace \
> +      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [libglvnd libGL]}"
> +    wrapProgram $out/bin/glretrace \
> +      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [libglvnd libGL]}"

The problem with these binaries is that they don't have the library in their `NEEDED` ELF field, so we can't set the RPATH automatically.

However, you should be able to use something like this to extend the rpath in `postFixup`:

```bash
for f in $out/bin/*; do
  patchelf --set-rpath "${stdenv.lib.makeLibraryPath [ libglvnd libGL ]}:$(patchelf --print-rpath $f)" $f 
done
```
