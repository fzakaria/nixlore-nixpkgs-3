From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 07:25:55 +0000
Message-ID: <34831.rc168395399@nixpkgs.nixlore.dev>
In-Reply-To: <34831.rc168388357@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev> <34831.rc168388357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#discussion_r168395399
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17327,7 +17327,10 @@ with pkgs;
>  
>    syncplay = callPackage ../applications/networking/syncplay { };
>  
> -  syncthing = callPackage ../applications/networking/syncthing { };
> +  inherit (callPackages ../applications/networking/syncthing { })
> +    syncthing
> +    syncthing-discovery
> +    syncthing-relay;

Done!  It needed a small patch since it wasn't a build target by default.
