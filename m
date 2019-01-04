From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Re-add security features based on GCC plugins in 4.18+ hardened kernels
Date: Fri, 04 Jan 2019 11:45:36 +0000
Message-ID: <53369.rc245277554@nixpkgs.nixlore.dev>
In-Reply-To: <53369.rc245268169@nixpkgs.nixlore.dev>
References: <53369@nixpkgs.nixlore.dev> <53369.rc245268169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53369#discussion_r245277554
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -90,7 +93,9 @@ let
>  
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>      nativeBuildInputs = [ perl ]
> -      ++ lib.optionals (stdenv.lib.versionAtLeast version "4.16") [ bison flex ];
> +      ++ lib.optionals (stdenv.lib.versionAtLeast version "4.16") [ bison flex ]
> +      # For GCC plugins support.
> +      ++ lib.optionals (stdenv.lib.versionAtLeast version "4.18") [ gmp libmpc mpfr ];

My understanding is that generic.nix builds its .config without using the facilities from manual-config.nix (it overrides configfile). As such I'm not sure whether we can DRY this :/

Agreed about the version guarding, I just guarded it to match the removed condition in hardened-config.nix. We could probably remove it -- the deps are in stdenv anyway if I'm not mistaken, they're not really going to hurt much :) I'll fix that tonight.
