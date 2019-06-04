From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Tue, 04 Jun 2019 20:04:02 +0000
Message-ID: <57947.rc290473388@nixpkgs.nixlore.dev>
In-Reply-To: <57947.rc290380550@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev> <57947.rc290380550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#discussion_r290473388
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -76,4 +87,10 @@ stdenvNoCC.mkDerivation rec {
>      platforms = [ "x86_64-linux" "x86_64-darwin" ];
>      maintainers = [ maintainers.bhipple ];
>    };
> -}
> + } // stdenvNoCC.lib.optionalAttrs stdenvNoCC.isLinux {
> +  # Since on Linux binaries are unmodified, they do not depend on stdenv
> +	# and we can make them fixed-output derivations for cache efficiency.

This comment is a cut and paste from the previous version, but OK, I'll modify it.
