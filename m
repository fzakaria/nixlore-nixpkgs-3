From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomseeker: fix build by using qt wrapper hook
Date: Fri, 14 Feb 2020 04:58:47 +0000
Message-ID: <79794.rc379251119@nixpkgs.nixlore.dev>
In-Reply-To: <79794.rc378533017@nixpkgs.nixlore.dev>
References: <79794@nixpkgs.nixlore.dev> <79794.rc378533017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79794#discussion_r379251119
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2877,7 +2877,9 @@ in
>      inherit (darwin.apple_sdk.frameworks) CoreBluetooth ForceFeedback IOKit OpenGL;
>    };
>  
> -  doomseeker = qt5.callPackage ../applications/misc/doomseeker { };
> +  doomseeker = qt5.callPackage ../applications/misc/doomseeker {
> +    inherit (stdenv.cc) isClang;

I'll leave it up to you.  Since this package is supposed to be built with a call to the `mkDerivation` inside `qt5`, and is NOT supposed to use `stdenv.mkDerivation`, I think it's a little clearer to leave `stdenv` out of scope entirely and just pass in the boolean, but I don't feel too strongly one way or the other.
