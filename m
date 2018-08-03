From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: use python3
Date: Fri, 03 Aug 2018 17:48:16 +0000
Message-ID: <44411.rc207619451@nixpkgs.nixlore.dev>
In-Reply-To: <44411.rc207595704@nixpkgs.nixlore.dev>
References: <44411@nixpkgs.nixlore.dev> <44411.rc207595704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44411#discussion_r207619451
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

But for Python applications, it's common to require a specific version of a dependency. This can be done by overriding `pythonPackages` inside the application's expression.
