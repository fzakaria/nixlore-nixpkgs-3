From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Thu, 09 May 2019 09:42:24 +0000
Message-ID: <61142.rc282413061@nixpkgs.nixlore.dev>
In-Reply-To: <61142.rc282372442@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev> <61142.rc282372442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#discussion_r282413061
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8204,7 +8315,7 @@ in
>      stdenv = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;
>    };
>  
> -  me_cleaner = pythonPackages.callPackage ../tools/misc/me_cleaner { };
> +  me_cleaner = python2Packages.callPackage ../tools/misc/me_cleaner { };

You are right, a lot of the packages probably work with python3 though I consider that out-of-scope for this PR.
