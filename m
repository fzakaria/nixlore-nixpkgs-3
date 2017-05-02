From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagej: init at 150
Date: Tue, 02 May 2017 06:09:30 +0000
Message-ID: <25249.rc114253780@nixpkgs.nixlore.dev>
In-Reply-To: <25249.rc114149969@nixpkgs.nixlore.dev>
References: <25249@nixpkgs.nixlore.dev> <25249.rc114149969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25249#discussion_r114253780
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14197,6 +14197,8 @@ with pkgs;
>      inherit (perlPackages.override { pkgs = pkgs // { imagemagick = imagemagickBig;}; }) PerlMagick;
>    };
>  
> +  imagej = callPackage ../applications/graphics/imagej { };

> What is the motivation for returning a set to begin with?

The reason I've used a set stems from my ignorance on a fundamental level; and on a superficial level, it is because jvm based nix packages I've consulted were popular giants like eclipse.
