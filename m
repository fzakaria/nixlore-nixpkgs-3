From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libva, libva-utils and vaapiIntel: split into v1 and v2
Date: Mon, 18 Dec 2017 15:51:45 +0000
Message-ID: <32796.rc157521939@nixpkgs.nixlore.dev>
In-Reply-To: <32796.patch.0c30cd13d7a8@nixpkgs.nixlore.dev>
References: <32796@nixpkgs.nixlore.dev> <32796.patch.0c30cd13d7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32796#discussion_r157521939
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9833,9 +9833,19 @@ with pkgs;
>      withUtils = false;
>    });
>  
> -  libva = callPackage ../development/libraries/libva { };
> -  libva-full = libva.override { minimal = false; };
> -  libva-utils = callPackage ../development/libraries/libva-utils { };
> +  inherit (callPackage ../development/libraries/libva { })

There's `callPackages` too for this sort of thing. Better so that `override` works per-package, rather than being lost.
