From: "judah" <judah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: work around linker limits on Mac OS X Sierra.
Date: Fri, 05 May 2017 21:47:14 +0000
Message-ID: <25537.rc115093630@nixpkgs.nixlore.dev>
In-Reply-To: <25537.rc115065324@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev> <25537.rc115065324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537#discussion_r115093630
X-GitHub-Login: judah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -228,6 +228,23 @@ stdenv.mkDerivation ({
>          configureFlags+=" --extra-lib-dirs=$p/lib"
>        fi
>      done
> +  '' + (optionalString stdenv.isDarwin ''

It's a no-op in that case since static libraries have the different extension `*.a` and aren't affected by the `dynamic-library-dirs` field.
