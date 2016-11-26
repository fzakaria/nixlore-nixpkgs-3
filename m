From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 16:22:22 +0000
Message-ID: <15043.rc89673834@nixpkgs.nixlore.dev>
In-Reply-To: <15043.patch.05c12f147e93@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.patch.05c12f147e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89673834
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/platforms.nix b/pkgs/top-level/platforms.nix
> @@ -443,4 +443,12 @@ rec {
>      };
>    };
>  
> +  chooseDefault = { system }:
> +    if system == "armv6l-linux" then raspberrypi

nit: rename `chooseDefault` by `selectPlatformBySystem`.  No need to wrap the argument in an attribute set.
