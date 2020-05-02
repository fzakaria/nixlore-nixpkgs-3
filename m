From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: fix to find OpenGL libraries
Date: Sat, 02 May 2020 15:38:47 +0000
Message-ID: <86475.rc418972749@nixpkgs.nixlore.dev>
In-Reply-To: <86475.rc418967449@nixpkgs.nixlore.dev>
References: <86475@nixpkgs.nixlore.dev> <86475.rc418967449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86475#discussion_r418972749
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -15,7 +15,42 @@ stdenv.mkDerivation rec {
> [...]
> +    done
> +
> +    # Theses open the OpenGL driver at runtime, but it is not listed as NEEDED libraries. They need
> +    # a reference to libglvnd and libGL.
> +    for i in $out/bin/eglretrace $out/bin/glretrace
> +    do
> +      echo "Patching RPath for $i"
> +      patchelf --set-rpath "${stdenv.lib.makeLibraryPath [libglvnd libGL]}:$(patchelf --print-rpath $i)" $i

Done.
