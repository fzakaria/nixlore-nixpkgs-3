From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 13:28:12 +0000
Message-ID: <53300.rc245477972@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245477533@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245477533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245477972
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20805,7 +20805,9 @@ in
>  
>    openmw-tes3mp = libsForQt5.callPackage ../games/openmw/tes3mp.nix { };
>  
> -  openra = callPackage ../games/openra { lua = lua5_1; };
> +  inherit (import ../games/openra/builds.nix pkgs) buildOpenRAEngine buildOpenRAMod openra-engines openra-mods;

Please elaborate. I can only guess at what you mean. Do you mean `buildOpenRAEngine` and `buildOpenRAMod` should not go in the `pkgs` namespace? Do you mean they all should go in like an `openra` namespace? I would argue `openra` should keep pointing to the stable release of the OpenRA engine.
