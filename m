From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Thu, 30 Apr 2020 01:47:46 +0000
Message-ID: <85922.rc417709980@nixpkgs.nixlore.dev>
In-Reply-To: <85922.patch.5c3930046361@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.patch.5c3930046361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r417709980
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13633,7 +13635,10 @@ in
>  
>    mtpfs = callPackage ../tools/filesystems/mtpfs { };
>  
> -  mtxclient = callPackage ../development/libraries/mtxclient { };
> +  mtxclient = callPackage ../development/libraries/mtxclient {
> +    # https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619287177
> +    stdenv = if stdenv.isDarwin then llvmPackages_9.stdenv else stdenv;

Given the comment above, this doesn't make sense, we are using clang-7 and upstream tests with clang-6. Anyway, if this doesn't help to fix the build, we probably don't need to take in this trivial change.
