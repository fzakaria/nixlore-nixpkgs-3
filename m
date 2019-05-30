From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Thu, 30 May 2019 19:25:36 +0000
Message-ID: <57947.rc289136416@nixpkgs.nixlore.dev>
In-Reply-To: <57947.rc289116070@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.rc289116070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r289136416
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -51,18 +58,22 @@ stdenvNoCC.mkDerivation rec {
> [...]
>    '';
>  
> +  # fixDarwinDylibName fails for libmkl_cdft_core.dylib because the
> +  # larger updated load commands do not fit. Use install_name_tool
> +  # explicitly and ignore the error.
> +  postFixup = stdenvNoCC.lib.optionalString stdenvNoCC.isDarwin ''
> +      for f in $out/lib/*.dylib; do
> +          install_name_tool -id $out/lib/`basename $f` $f || true

Fixed, thanks.
