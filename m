From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: work around linker limits on Mac OS X Sierra.
Date: Fri, 05 May 2017 16:33:19 +0000
Message-ID: <25537.rc115038109@nixpkgs.nixlore.dev>
In-Reply-To: <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev> <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537#discussion_r115038109
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -228,6 +228,25 @@ stdenv.mkDerivation ({
>          configureFlags+=" --extra-lib-dirs=$p/lib"
>        fi
>      done
> +
> +    if "${if stdenv.isDarwin then "true" else "false"}"; then

Considering the fact you *have* conditionals in the Nix language, why is that feature used here to create input for yet another level of conditional that's evaluated by the shell? This looks awkward. Is there a deeper reason for this implementation choice?
