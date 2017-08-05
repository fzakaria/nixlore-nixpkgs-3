From: "grantwwu" <grantwwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Sat, 05 Aug 2017 21:37:17 +0000
Message-ID: <27972.rc131530061@nixpkgs.nixlore.dev>
In-Reply-To: <27972.rc131529539@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev> <27972.rc131529539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#discussion_r131530061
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

Should all packages that are Python 2 or 3 only change to that convention?  There are a few other packages that do that, like beets, buildbot, and catfish.
