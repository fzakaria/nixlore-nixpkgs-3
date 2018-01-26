From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Carnix: 0.5.0 -> 0.6.0
Date: Fri, 26 Jan 2018 10:43:53 +0000
Message-ID: <34238.rc164081031@nixpkgs.nixlore.dev>
In-Reply-To: <34238.patch.1d70a7838396@nixpkgs.nixlore.dev>
References: <34238@nixpkgs.nixlore.dev> <34238.patch.1d70a7838396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34238#discussion_r164081031
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6476,7 +6476,11 @@ with pkgs;
> [...]
>    buildRustCrate = callPackage ../build-support/rust/build-rust-crate.nix { };
>  
> -  carnix = (callPackage ../build-support/rust/carnix.nix { }).carnix_0_5_2;
> +  carnix =
> +    let carnix = callPackage ../build-support/rust/carnix.nix { };
> +        carnixFeatures = carnix.carnix_0_6_0_features {};
> +    in
> +    carnix.carnix_0_6_0 carnixFeatures;

It would be a nice feature to have an alias for the latest version of the crate, that is build in the Cargo.toml. Then there would be no need to always update `all-packages.nix`.
