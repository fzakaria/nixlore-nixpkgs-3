From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix/bitwig
Date: Wed, 21 Nov 2018 23:54:44 +0000
Message-ID: <50652.rc235569346@nixpkgs.nixlore.dev>
In-Reply-To: <50652.rc235567445@nixpkgs.nixlore.dev>
References: <50652@nixpkgs.nixlore.dev> <50652.rc235567445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50652#discussion_r235569346
X-GitHub-Login: Mic92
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

It is quite a common pattern in nixpkgs that we keep have aliases like that even if there are only two versions.
