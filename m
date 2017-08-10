From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #27757: Make Deluge only available under Python 2
Date: Thu, 10 Aug 2017 08:27:41 +0000
Message-ID: <27972.rc132392133@nixpkgs.nixlore.dev>
In-Reply-To: <27972.rc131529539@nixpkgs.nixlore.dev>
References: <27972@nixpkgs.nixlore.dev> <27972.rc131529539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27972#discussion_r132392133
X-GitHub-Login: FRidh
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

The explicit version is used when it is also needed. If the package may work with both versions then  no version is used. Its kind of analogous to PEP 394 https://www.python.org/dev/peps/pep-0394/.
