From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Fri, 12 Oct 2018 17:12:37 +0000
Message-ID: <44439.rc224856594@nixpkgs.nixlore.dev>
In-Reply-To: <44439.rc208382334@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.rc208382334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r224856594
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -71,6 +71,25 @@ with pkgs;
>  
>    common-updater-scripts = callPackage ../common-updater/scripts.nix { };
>  
> +  ### Push NixOS tests inside the fixed point
> +
> +  nixosTests =
> +    let
> +      system = builtins.currentSystem;

@Ericson2314 ping :) (2 months sounds like a reasonable waiting time :p)
