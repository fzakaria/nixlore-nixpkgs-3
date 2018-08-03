From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: use python3
Date: Fri, 03 Aug 2018 16:23:17 +0000
Message-ID: <44411.rc207598247@nixpkgs.nixlore.dev>
In-Reply-To: <44411.rc207595704@nixpkgs.nixlore.dev>
References: <44411@nixpkgs.nixlore.dev> <44411.rc207595704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44411#discussion_r207598247
X-GitHub-Login: dotlambda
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

Using that is discouraged because that way, you lose the ability to override the python package set. Overriding a single dependency is not always what you want because you cannot use multiple versions of the same python package.
