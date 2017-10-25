From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: use threadsafe hdf5
Date: Wed, 25 Oct 2017 20:39:21 +0000
Message-ID: <30682.rc146980150@nixpkgs.nixlore.dev>
In-Reply-To: <30682.rc146782950@nixpkgs.nixlore.dev>
References: <30682@nixpkgs.nixlore.dev> <30682.rc146782950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30682#discussion_r146980150
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13649,7 +13656,9 @@ with pkgs;
>  
>    airwave = callPackage ../applications/audio/airwave/default.nix { };
>  
> -  alembic = callPackage ../development/libraries/alembic {};
> +  alembic = callPackage ../development/libraries/alembic {
> +    hdf5 = hdf5-threadsafe;
> +  };

You mean to directly use `hdf5-threadsafe` inside `alembic`? Yes, that's a solution. I'll update the PR with this.
