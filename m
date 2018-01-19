From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt 5: Fix debug flags
Date: Fri, 19 Jan 2018 15:11:29 +0000
Message-ID: <34047.rc162646761@nixpkgs.nixlore.dev>
In-Reply-To: <34047.patch.4a39533ab3a6@nixpkgs.nixlore.dev>
References: <34047@nixpkgs.nixlore.dev> <34047.patch.4a39533ab3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34047#discussion_r162646761
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -14,7 +14,10 @@ let
>        ++ optional (debug != null)
>            (if debug then "CONFIG+=debug" else "CONFIG+=release");
>  
> -    NIX_CFLAGS_COMPILE = optional (debug != null) "-DQT_NO_DEBUG";
> +    NIX_CFLAGS_COMPILE =
> +      let arg = args.NIX_CFLAGS_COMPILE or []; in
> +      optional (debug == true) "-DQT_NO_DEBUG"
> +      ++ (if builtins.isList arg then arg else [arg]);

Note that there is `lib.toList` for this purpose.
