From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/bitwig
Date: Wed, 21 Nov 2018 23:39:58 +0000
Message-ID: <50652.rc235567445@nixpkgs.nixlore.dev>
In-Reply-To: <50652.patch.3a9462795f3d@nixpkgs.nixlore.dev>
References: <50652@nixpkgs.nixlore.dev> <50652.patch.3a9462795f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50652#discussion_r235567445
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11157,7 +11157,9 @@ with pkgs;
>  
>    libxdg_basedir = callPackage ../development/libraries/libxdg-basedir { };
>  
> -  libxkbcommon = callPackage ../development/libraries/libxkbcommon { };
> +  libxkbcommon = libxkbcommon_8;
> +  libxkbcommon_8 = callPackage ../development/libraries/libxkbcommon { };

Introducing `libxkbcommon_8` and aliasing it to `libxkbcommon` shouldn't be done for something as trivial as this.
