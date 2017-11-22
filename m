From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.autoflake: init at 1.0
Date: Wed, 22 Nov 2017 08:17:54 +0000
Message-ID: <31879.rc152492820@nixpkgs.nixlore.dev>
In-Reply-To: <31879.rc152379849@nixpkgs.nixlore.dev>
References: <31879@nixpkgs.nixlore.dev> <31879.rc152379849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31879#discussion_r152492820
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -511,6 +511,8 @@ with pkgs;
>      python3Packages = python34Packages;
>    };
>  
> +  autoflake = callPackage ../development/python-modules/autoflake { };

Yep, I'll do that, thanks!

Or, maybe can I dig `pkgs/development/tools/python/` and use the directory?
Langs like `guile`, `haskell`, `ocaml`, `java`, .. seem to be doing that.
`go` is a notable exception and spreads `goimports`, `gotags` etc right under `developement/tools`.
