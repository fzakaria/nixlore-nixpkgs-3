From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Thu, 09 May 2019 07:46:54 +0000
Message-ID: <61142.rc282372442@nixpkgs.nixlore.dev>
In-Reply-To: <61142.patch.e23256d5d627@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev> <61142.patch.e23256d5d627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#discussion_r282372442
X-GitHub-Login: rnhmjoj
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

Some of these packages probably already work in python3. For example me_cleaner does.
