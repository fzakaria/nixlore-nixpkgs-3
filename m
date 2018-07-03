From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Idris: Wrap with IDRIS_CC
Date: Tue, 03 Jul 2018 17:23:03 +0000
Message-ID: <42855.rc199889136@nixpkgs.nixlore.dev>
In-Reply-To: <42855.patch.636cd3cba96d@nixpkgs.nixlore.dev>
References: <42855@nixpkgs.nixlore.dev> <42855.patch.636cd3cba96d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42855#discussion_r199889136
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/idris-wrapper.nix b/pkgs/development/idris-modules/idris-wrapper.nix
> @@ -1,14 +1,12 @@
> [...]
> -  meta.platforms = idris.meta.platforms;
>    postBuild = ''
>      wrapProgram $out/bin/idris \
> -      --suffix PATH : ${ stdenv.lib.makeBinPath path } \
> -      --suffix LIBRARY_PATH : ${stdenv.lib.makeLibraryPath lib}
> -      '';
> -  }
> +      --run 'export IDRIS_CC=''${IDRIS_CC:-${lib.getBin gcc}/bin/gcc}' \

Can we use `makeWrapper`'s `--set` parameter here? See:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L16
