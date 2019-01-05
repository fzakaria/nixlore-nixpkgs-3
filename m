From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Sat, 05 Jan 2019 15:38:56 +0000
Message-ID: <53300.rc245480752@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245477533@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245477533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245480752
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

Done.
