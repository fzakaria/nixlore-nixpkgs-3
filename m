From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] TI MSP430 cross compiling
Date: Fri, 29 Mar 2019 13:16:03 +0000
Message-ID: <58330.rc270402879@nixpkgs.nixlore.dev>
In-Reply-To: <58330.patch.c17cf32a3724@nixpkgs.nixlore.dev>
References: <58330@nixpkgs.nixlore.dev> <58330.patch.c17cf32a3724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58330#discussion_r270402879
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8372,6 +8372,16 @@ in
> [...]
>    };
>  
> +  msp430GccSupport = callPackage ../development/misc/msp430/gcc-support.nix { };
> +
> +  msp430Newlib      = callPackage ../development/misc/msp430/newlib.nix { };
> +  msp430NewlibCross = callPackage ../development/misc/msp430/newlib.nix {
> +    inherit (pkgs.buildPackages.xorg) lndir;
> +    newlib = pkgs.newlibCross;

We really shouldn't use `pkgs.*Cross` in nixpkgs...almost ever. (@matthewbauer I told you this would happen!)

~~See what the others do with the special stdenv instead.~~ oh it's already `stdenvNoCC`, that will be fine.
