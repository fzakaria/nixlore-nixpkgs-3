From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: openjdk: 11.0.2 -> 12
Date: Mon, 01 Apr 2019 13:21:53 +0000
Message-ID: <58602.rc270863282@nixpkgs.nixlore.dev>
In-Reply-To: <58602.patch.effc0c8860a3@nixpkgs.nixlore.dev>
References: <58602@nixpkgs.nixlore.dev> <58602.patch.effc0c8860a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58602#discussion_r270863282
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/default.nix b/pkgs/development/compilers/openjdk/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +        BINLIBS=$(find $OUTPUTDIR/bin/ -type f; find $OUTPUTDIR -name \*.so\*)
> +        echo "$BINLIBS" | while read i; do
> +          patchelf --set-rpath "$LIBDIRS:$(patchelf --print-rpath "$i")" "$i" || true
> +          patchelf --shrink-rpath "$i" || true
> +        done
> +      done
> +
> +      # Test to make sure that we don't depend on the bootstrap

If you prefer, you can use `disallowedReferences` instead (see https://nixos.org/nix/manual/#sec-advanced-attributes)
