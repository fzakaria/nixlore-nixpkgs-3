From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Thu, 30 Apr 2020 07:25:24 +0000
Message-ID: <85922.rc417807695@nixpkgs.nixlore.dev>
In-Reply-To: <85922.rc417709980@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev> <85922.rc417709980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#discussion_r417807695
X-GitHub-Login: doronbehar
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

I got the impression that using this stdenv does help, but I'll put my mind to it no more. I'm putting a single commit for both mtxclient and nheko with a link to that comment by upstream.
