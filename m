From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitAndTools.pre-commit: init at 1.10.4
Date: Mon, 30 Jul 2018 21:43:06 +0000
Message-ID: <44239.rc206332095@nixpkgs.nixlore.dev>
In-Reply-To: <44239.r141728426@nixpkgs.nixlore.dev>
References: <44239@nixpkgs.nixlore.dev> <44239.r141728426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44239#discussion_r206332095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8420,6 +8420,8 @@ with pkgs;
>  
>    pyprof2calltree = pythonPackages.callPackage ../development/tools/profiling/pyprof2calltree { };
>  
> +  pre-commit = pythonPackages.callPackage ../development/tools/pre-commit { };

Please don't use `pythonPackages` here, but as argument in the expression.
