From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 14:37:09 +0000
Message-ID: <34379.rc164448136@nixpkgs.nixlore.dev>
In-Reply-To: <34379.patch.7cca2b42ef1c@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev> <34379.patch.7cca2b42ef1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164448136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7780,6 +7780,8 @@ with pkgs;
>  
>    pprof = callPackage ../development/tools/profiling/pprof { };
>  
> +  pyprof2calltree = callPackage ../development/tools/profiling/pyprof2calltree { };

You need to use `pythonPackages.callPackage` or `python3Packages.callPackage`.
