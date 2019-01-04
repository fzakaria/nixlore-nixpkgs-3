From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Re-add security features based on GCC plugins in 4.18+ hardened kernels
Date: Fri, 04 Jan 2019 10:58:05 +0000
Message-ID: <53369.rc245268169@nixpkgs.nixlore.dev>
In-Reply-To: <53369.patch.c789f642f02d@nixpkgs.nixlore.dev>
References: <53369@nixpkgs.nixlore.dev> <53369.patch.c789f642f02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53369#discussion_r245268169
X-GitHub-Login: joachifm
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

These deps are added via manual-config.nix since a04d8532c2385ab3e217d06bd3592d0386b6caa3 Is that no longer sufficient? In any case, it'd be nice to add them in only one place, whichever is most appropriate. I'm also unsure why this would need to be version guarded? gcc plugins should be supported for 4.8 onwards, unless something has changed in this regard.
