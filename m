From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: use python3
Date: Fri, 03 Aug 2018 17:30:40 +0000
Message-ID: <44411.rc207614974@nixpkgs.nixlore.dev>
In-Reply-To: <44411.rc207595704@nixpkgs.nixlore.dev>
References: <44411@nixpkgs.nixlore.dev> <44411.rc207595704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44411#discussion_r207614974
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20461,7 +20461,7 @@ with pkgs;
>  
>    ### SCIENCE/MATH
>  
> -  almonds = pythonPackages.callPackage ../applications/science/math/almonds { };
> +  almonds = callPackage ../applications/science/math/almonds { };

But the same applies to the `pkgs` package set. Using `.override` on a derivation only overrides the immediate deps, not the whole set. If anybody wanted to override the whole set, they can use overlays.

Edit: Oh well it doesn't matter much
