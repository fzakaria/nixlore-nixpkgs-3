From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomseeker: fix build by using qt wrapper hook
Date: Wed, 12 Feb 2020 21:50:25 +0000
Message-ID: <79794.rc378533017@nixpkgs.nixlore.dev>
In-Reply-To: <79794.patch.4f868f6d36b2@nixpkgs.nixlore.dev>
References: <79794@nixpkgs.nixlore.dev> <79794.patch.4f868f6d36b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79794#discussion_r378533017
X-GitHub-Login: worldofpeace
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

it would be simpler to just use `stdenv.cc.isClang` in the expression?
