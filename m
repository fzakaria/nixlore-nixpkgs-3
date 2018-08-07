From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Tue, 07 Aug 2018 20:56:25 +0000
Message-ID: <44439.rc208382334@nixpkgs.nixlore.dev>
In-Reply-To: <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.patch.02e1f00ffdd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r208382334
X-GitHub-Login: Profpatsch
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

This doesn’t work, I think. cc @Ericson2314
