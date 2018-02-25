From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Sun, 25 Feb 2018 18:35:40 +0000
Message-ID: <35569.rc170462255@nixpkgs.nixlore.dev>
In-Reply-To: <35569.r99151399@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev> <35569.r99151399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#discussion_r170462255
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21784,6 +21784,8 @@ EOF
>    pysigset = callPackage ../development/python-modules/pysigset { };
>  
>    us = callPackage ../development/python-modules/us { };
> +
> +  diceware = callPackage ../tools/security/diceware { };

This is an application and should therefore be called directly from `all-packages.nix`, and not via `python-packages.nix`.
