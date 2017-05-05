From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: work around linker limits on Mac OS X Sierra.
Date: Fri, 05 May 2017 16:33:32 +0000
Message-ID: <25537.rc115038150@nixpkgs.nixlore.dev>
In-Reply-To: <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
References: <25537@nixpkgs.nixlore.dev> <25537.patch.2caa7b88ae52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25537#discussion_r115038150
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -97,6 +97,29 @@ symlinkJoin {
>        fi
>      done
>  
> +    # Work around a linker limit in Mac OS X Sierra (see generic-builder.nix):
> +    if "${if stdenv.isDarwin then "true" else "false"}"; then

dito
