From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Mon, 29 Oct 2018 02:33:02 +0000
Message-ID: <49342.rc228782888@nixpkgs.nixlore.dev>
In-Reply-To: <49342.patch.4278088c4c88@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev> <49342.patch.4278088c4c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#discussion_r228782888
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -664,6 +664,10 @@ in {
>      hdf5 = pkgs.hdf5.override { zlib = pkgs.zlib; };
>    };
>  
> +  trueskill = callPackage ../development/python-modules/trueskill {
> +    inherit (self) six;

Why do you need this? `callPackage` already provides the `self` scope.
