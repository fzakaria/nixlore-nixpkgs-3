From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Thu, 23 Aug 2018 15:39:04 +0000
Message-ID: <44439.rc212358101@nixpkgs.nixlore.dev>
In-Reply-To: <44439.rc208382334@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev> <44439.rc208382334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#discussion_r212358101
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

I don't really know: NixOS test derivations are supposed to be built on the local system, which I'd guess to be `builtins.currentSystem`? Not sure at all though, so cc @Ericson2314 indeed :) I.must find it hard to imagine what's the cross-derivation story of NIxOS tests.
