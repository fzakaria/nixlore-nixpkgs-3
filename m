From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: fix to find OpenGL libraries
Date: Sat, 02 May 2020 12:32:08 +0000
Message-ID: <86475.rc418953383@nixpkgs.nixlore.dev>
In-Reply-To: <86475.rc418719949@nixpkgs.nixlore.dev>
References: <86475@nixpkgs.nixlore.dev> <86475.rc418719949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86475#discussion_r418953383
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

There is no more wrapper for `LD_LIBRARY_PATH`. I'm overriding the `rpath` with the `/run/opengl-driver` path. I don't really understand why this is needed, but considering that:
- It fixs it
- It does not increase the runtime closure
- I don't see how it can break anything.

I do think not fully understanding the problem is fine ;)
