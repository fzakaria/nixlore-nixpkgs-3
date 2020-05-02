From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: fix to find OpenGL libraries
Date: Sat, 02 May 2020 09:50:18 +0000
Message-ID: <86475.rc418938309@nixpkgs.nixlore.dev>
In-Reply-To: <86475.rc418719949@nixpkgs.nixlore.dev>
References: <86475@nixpkgs.nixlore.dev> <86475.rc418719949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86475#discussion_r418938309
X-GitHub-Login: flokli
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

Could it be you didn't do `hardare.opengl.enable = true` in your configuration? My [earlier sent snippet](https://github.com/NixOS/nixpkgs/pull/86475#discussion_r418722639) only gets applied when you enable it, but assuming you never rebooted since then, there might be dangling symlinks in `/run/opengl-driver*`…

Most desktop manager modules do enable this, but you might have a custom configuration.
