From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Tue, 11 Apr 2017 15:01:07 +0000
Message-ID: <24772.rc110926245@nixpkgs.nixlore.dev>
In-Reply-To: <24772.r32130616@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev> <24772.r32130616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#discussion_r110926245
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -498,7 +507,7 @@ with pkgs;
>    });
>  
>    androidenv = callPackage ../development/mobile/androidenv {
> -    pkgs_i686 = pkgsi686Linux;
> +    pkgs-i686 = pkgs-i686;

Knowing that `callPackage` is used, this attribute can be removed, as it would be inherited from `self` anyway.
