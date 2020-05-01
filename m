From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: fix to find OpenGL libraries
Date: Fri, 01 May 2020 21:59:22 +0000
Message-ID: <86475.rc418755868@nixpkgs.nixlore.dev>
In-Reply-To: <86475.rc418719949@nixpkgs.nixlore.dev>
References: <86475@nixpkgs.nixlore.dev> <86475.rc418719949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86475#discussion_r418755868
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -15,7 +15,31 @@ stdenv.mkDerivation rec {
> [...]
> +    # Apitrace wraps some program. For some reason, they are not able to find
> +    # the OpenGL driver anymore.
> +    # We add back the position of the driver to the library search path.
> +    # Adding the path for path 32 and 64 bits have no impact on the closure and
> +    # is simpler because at build time of api trace, we don't know if the
> +    # traced program will be 64 or 32 bits.
> +    wrapProgram $out/bin/apitrace \
> +      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib:/run/opengl-driver-32/lib"

Well, on non-nixos these directory does not exists (and that's the reason why OpenGL does not work on non nixos by default).
This is not inherited now. This changed recently (I'm too lazy to find the commit reference). But now it appear in the runpath of all the OpenGL binaries in nix. Search for `addGLRunpath` in the nixpkgs. However, for reasons that I don't understand, once wrapped by `apitrace`, binaries are not able to find the opengl lib anymore.

This fix is dubious, but I cannot find a better solution.
