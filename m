From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Sun, 20 Aug 2017 07:33:16 +0000
Message-ID: <27972.rc134108513@nixpkgs.nixlore.dev>
In-Reply-To: <27972.rc131529539@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev> <27972.rc131529539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#discussion_r134108513
X-GitHub-Login: grantwwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1610,7 +1610,9 @@ with pkgs;
>  
>    ddrescue = callPackage ../tools/system/ddrescue { };
>  
> -  deluge = python2Packages.deluge; # Package should be moved out of python-packages.nix
> +  deluge = callPackage ../applications/networking/p2p/deluge {
> +    pythonPackages = python2Packages;

I'm asking mainly what we should do with these packages:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L1223
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6667
https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L13524
